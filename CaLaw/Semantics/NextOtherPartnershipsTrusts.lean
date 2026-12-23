import CaLaw.Rules.PartnershipsTrusts
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherPartnershipsTrusts
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_96_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who is a member of a partnership" = true ∧
    x.premise "Taxpayer is a member of a partnership" = true ∧
    x.premise "Paragraph (a): partnership treated as a separate person resident in Canada" = true ∧
    x.premise "Paragraph (b): taxation year of the partnership treated as its fiscal period" = true ∧
    x.premise "Paragraph (c): each activity (including ownership of property) carried on as a separate person, computing (i) each taxable capital gain and allowable capital loss and (ii) each income and loss from each other source or sources in a particular place" = true ∧
    x.premise "Paragraph (d): computed without reference to ss. 34.1, 34.2, 59(1), 59(3.2)(c.1), 66.1(1), 66.2(1) and 66.4(1), and with no deduction under ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21 and 66.4" = true ∧
    x.premise "Paragraph (e): gain from disposition of land used in a farming business of the partnership computed without reference to paragraph 53(1)(i)" = true ∧
    x.premise "Paragraph (e.1): the excess, if any, of total amounts under 37(1)(a)-(c.1) over total amounts under 37(1)(d)-(g) at year end is deducted under 37(1) by the partnership" = true ∧
    x.premise "Paragraph (f): partnership income from any source flows through to the taxpayer's taxation year in which the partnership's taxation year ends, to the extent of the taxpayer's share" = true ∧
    x.premise "Paragraph (g): partnership loss from any source, reduced for a specified member (s. 248(1) without para. (b)) by the partnership's s. 37 deduction for that source (and nil in any other case), flows through to the extent of the taxpayer's share" = true ∧
    x.defeats "34.1" = false ∧
    x.defeats "34.2" = false ∧
    x.defeats "59(1)" = false ∧
    x.defeats "59(3.2)(c.1)" = false ∧
    x.defeats "66.1(1)" = false ∧
    x.defeats "66.2(1)" = false ∧
    x.defeats "66.4(1)" = false ∧
    x.defeats "ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21 and 66.4" = false ∧
    x.defeats "53(1)(i)" = false ∧
    x.defeats "paragraph (b) of definition specified member in 248(1)" = false ∧
    x.performed "Where a taxpayer is a member of a partnership, the taxpayer's income, non-capital loss, net capital loss, restricted farm loss and farm loss, if any, for a taxation year, or taxable income earned in Canada for a taxation year, shall be computed as if the partnership were a separate person resident in Canada whose taxation year were its fiscal period, carrying on each partnership activity and computing each taxable capital gain, allowable capital loss, income and loss per source (without reference to ss. 34.1, 34.2, 59(1), 59(3.2)(c.1), 66.1(1), 66.2(1), 66.4(1), and with no deduction under ITAR s. 29, 65(1), 66, 66.1, 66.2, 66.21, 66.4; farming land gains without reference to 53(1)(i); mandatory s. 37(1) SR&ED net deduction), with the taxpayer's share of partnership income and loss flowing through for the taxpayer's taxation year in which the partnership's taxation year ends (reducing a specified member's loss share by any s. 37 deduction)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1, and_assoc]

end rule_ITA_96_1

namespace rule_ITA_96_1_01

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_01.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer ceases to be a member of a partnership at any time in a fiscal period of the partnership" = true ∧
    x.premise "Subparagraph (b)(i): where cessation is because of the taxpayer's death, fiscal period deemed to end immediately before the s. 70(5) deemed disposition time" = true ∧
    x.premise "Subparagraph (b)(ii): in any other case, fiscal period deemed to end immediately before the time immediately before cessation" = true ∧
    x.candidate "If a taxpayer ceases to be a member of a partnership at any time in a fiscal period, (a) for the purposes of s. 96(1), ss. 34.1, 101 and 103 and para. 249.1(1)(b), and notwithstanding para. 98.1(1)(d), the taxpayer is deemed to be a member of the partnership at the end of the fiscal period, and (b) for the purposes of para. 96(2.1)(b), s. 40(3.12) and subparas. 53(1)(e)(i), (viii) and 53(2)(c)(i), the partnership's fiscal period is deemed to end immediately before the s. 70(5) death disposition time (if cessation is because of death) or immediately before the time immediately before cessation (in any other case)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_01, and_assoc]

end rule_ITA_96_1_01

namespace rule_ITA_96_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Principal activity of the partnership is carrying on a business in Canada" = true ∧
    x.premise "Members have entered into an agreement to allocate a share of partnership income or loss to a taxpayer who ceased to be a member of (i) the partnership, or (ii) a predecessor partnership that ceased to exist (or would have but for s. 98(1)) where either (A) the members of that predecessor partnership or (B) the members of another partnership in which immediately after that time any of the members in (A) became members agreed to make the allocation" = true ∧
    x.premise "Applies also to the retiring taxpayer's spouse, common-law partner, estate, heirs or a person referred to in s. 96(1.3)" = true ∧
    x.premise "Allocated share included in income for the taxation year in which the fiscal period ends" = true ∧
    x.candidate "For the purposes of s. 96(1) and ss. 34.1, 34.2, 101, 103 and 249.1, (a) where the principal activity of a partnership is carrying on a business in Canada and its members have entered into an agreement to allocate a share of the partnership's income or loss to a retiring partner (of that partnership, or of a ceased/s. 98(1)-continued predecessor partnership where the allocation agreement was made either by the predecessor's members or by members of a successor partnership joined immediately after by former members) or to the retiring partner's spouse, common-law partner, estate, heirs or a person referred to in s. 96(1.3), that person is deemed to be a member of the partnership, and (b) notwithstanding any other provision of the Act, all amounts equal to the allocated share of income or loss for a fiscal period shall be included in computing the taxpayer's income for the taxation year in which that fiscal period ends. (Bilingual note: in clause (a)(ii)(B), EN requires 'any of the members' of the predecessor to join the successor partnership whereas FR says 'les associés mentionnés à la division (A)'; also EN 'from any source or from sources in a particular place' vs FR 'provenant d'une ou de plusieurs sources en un endroit donné'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_1, and_assoc]

end rule_ITA_96_1_1

namespace rule_ITA_96_1_11

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_11.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The partnership is a SIFT partnership liable to tax for a taxation year under Part IX.1" = true ∧
    x.premise "Paragraph (a) reduces each source's income under 96(1)(f) by the applicable portion of taxable non-portfolio earnings (floored at zero via 'amount, if any')" = true ∧
    x.premise "Paragraph (b) deems receipt of a taxable Canadian corporation dividend equal to taxable non-portfolio earnings minus Part IX.1 tax payable" = true ∧
    x.defeats "96(1)" = false ∧
    x.candidate "If a SIFT partnership is liable to tax for a taxation year under Part IX.1, (a) paragraph 96(1)(f) is read so that partnership income from each source is reduced by the portion of the partnership's taxable non-portfolio earnings applicable to that source (floored at nil), and (b) the partnership is deemed to have received a dividend in the taxation year from a taxable Canadian corporation equal to the amount by which its taxable non-portfolio earnings for the year exceed the Part IX.1 tax payable for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_11, and_assoc]

end rule_ITA_96_1_11

namespace rule_ITA_96_1_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer disposing of a s. 96(1.1) income-share right" = true ∧
    x.premise "Taxpayer has a right to a share of partnership income or loss under an agreement referred to in s. 96(1.1)" = true ∧
    x.premise "Taxpayer disposes of that right in a taxation year" = true ∧
    x.performed "Where in a taxation year a taxpayer who has a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement disposes of that right, (a) the proceeds of disposition shall be included in computing the taxpayer's income for the year, and (b) for greater certainty, the cost of each property received as consideration is its fair market value at the time of disposition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_2, and_assoc]

end rule_ITA_96_1_2

namespace rule_ITA_96_1_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with a s. 96(1.1) or (1.2) income inclusion" = true ∧
    x.premise "An amount has been included in computing the taxpayer's income for the year by virtue of s. 96(1.1) or 96(1.2)" = true ∧
    x.premise "Deduction is capped at the lesser of the included amount and the excess of the right's cost over all amounts that were deductible (FR 'qui étaient déductibles') in respect of that right under s. 96(1.3) for previous taxation years" = true ∧
    x.invoked "Where an amount has been included in computing a taxpayer's income for a taxation year by virtue of s. 96(1.1) or 96(1.2), the taxpayer may deduct in computing income for the year the lesser of (a) the amount so included and (b) the amount, if any, by which the cost of the s. 96(1.1) right exceeds the total of all amounts in respect of that right that were deductible under s. 96(1.3) for previous taxation years (whether or not actually claimed)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_3, and_assoc]

end rule_ITA_96_1_3

namespace rule_ITA_96_1_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Right is a right to a share of partnership income or loss under an agreement referred to in s. 96(1.1)" = true ∧
    x.candidate "For the purposes of the Act, a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement is deemed not to be capital property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_4, and_assoc]

end rule_ITA_96_1_4

namespace rule_ITA_96_1_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer has a s. 96(1.1) right at the time of death" = true ∧
    x.candidate "Where at the time of a taxpayer's death the taxpayer has a right to a share of the income or loss of a partnership under a s. 96(1.1) agreement, subsections 70(2) to 70(4) apply." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_5, and_assoc]

end rule_ITA_96_1_5

namespace rule_ITA_96_1_6

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_6.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Partnership carries on a business in Canada at that time" = true ∧
    x.premise "Taxpayer is deemed by para. 96(1.1)(a) to be a member at that time" = true ∧
    x.defeats "34.2(18)" = false ∧
    x.candidate "If a partnership carries on a business in Canada at any time, each taxpayer deemed by para. 96(1.1)(a) to be a member of the partnership at that time is deemed to carry on the business in Canada at that time for the purposes of s. 2(3), ss. 34.1 and 150 and (subject to s. 34.2(18)) s. 34.2." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_6, and_assoc]

end rule_ITA_96_1_6

namespace rule_ITA_96_1_7

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_7.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer is a member of a partnership with a fiscal period ending in the taxpayer's particular taxation year" = true ∧
    x.premise "A is the taxpayer's taxable capital gain, allowable capital loss or allowable business investment loss otherwise determined under s. 96" = true ∧
    x.premise "B is the relevant fraction under para. 38(a), (a.1), (a.2), (b) or (c) for the particular year in respect of the taxpayer" = true ∧
    x.premise "C is the fraction used under s. 38 for the partnership's fiscal period" = true ∧
    x.candidate "Notwithstanding s. 96(1) or s. 38, where in a particular taxation year a taxpayer is a member of a partnership with a fiscal period ending in that year, the taxpayer's taxable capital gain, allowable capital loss or allowable business investment loss determined in respect of the partnership is adjusted by the formula A × B/C (where A is the amount otherwise determined under s. 96, B is the taxpayer's relevant s. 38 inclusion fraction for the particular year, and C is the s. 38 fraction used for the partnership's fiscal period). Computation stays in prose because Expr has no variable-denominator division. (Bilingual note: EN describes A as the taxpayer's gain/loss/ABIL for the particular year otherwise determined under s. 96; FR describes A as 'la part du contribuable' of the partnership's gain/loss/ABIL.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_7, and_assoc]

end rule_ITA_96_1_7

namespace rule_ITA_96_1_71

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_71.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_71 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Fraction C in s. 96(1.7) cannot be determined by the taxpayer" = true ∧
    x.premise "Fiscal period ended before February 28, 2000, or includes February 28, 2000 or October 17, 2000" = true ∧
    x.premise "Paragraph (a): ended before or began before February 28, 2000 -> 3/4" = true ∧
    x.premise "Paragraph (b): began after February 27, 2000 and before October 18, 2000 -> 2/3" = true ∧
    x.premise "Paragraph (c): any other case -> 1/2" = true ∧
    x.candidate "Where the fraction C in s. 96(1.7) cannot be determined by a taxpayer for a partnership fiscal period ending before February 28, 2000 or including February 28, 2000 or October 17, 2000, C is deemed to be 3/4 (if the period ended before or began before February 28, 2000), 2/3 (if it began after February 27, 2000 and before October 18, 2000), or 1/2 (in any other case)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_71, and_assoc]

end rule_ITA_96_1_71

namespace rule_ITA_96_1_8

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_8.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Individual transferred or lent property directly or indirectly, by means of a trust or any other means, to a person" = true ∧
    x.premise "The property or substituted property is an interest in a partnership" = true ∧
    x.premise "The person was a specified member of the partnership in the fiscal period" = true ∧
    x.candidate "For the purposes of s. 56(4.1) and ss. 74.1 and 74.3, where an individual has transferred or lent property directly or indirectly (including via a trust) to a person and the property or substituted property is a partnership interest, the person's share of partnership income or loss for a fiscal period in which the person was a specified member of the partnership is deemed to be income or loss from the property or substituted property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_1_8, and_assoc]

end rule_ITA_96_1_8

namespace rule_ITA_96_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The provisions of Subdivision J (ss. 96 to 103) shall be read and construed as if each of the assumptions in paragraphs 96(1)(a) to 96(1)(g) were made." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2, and_assoc]

end rule_ITA_96_2

namespace rule_ITA_96_2_01

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_01 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 96, 'taxpayer' includes a partnership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_01, and_assoc]

end rule_ITA_96_2_01

namespace rule_ITA_96_2_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-partnership limited partner" = true ∧
    x.premise "Taxpayer is, at any time in a taxation year, a limited partner of a partnership" = true ∧
    x.premise "Taxpayer is not a partnership (for tiered partnerships, para. (f) applies in ITA-96-2.1-F)" = true ∧
    x.premise "Loss is from a business (other than a farming business) or from property for a fiscal period ending in the taxation year" = true ∧
    x.performed "Notwithstanding s. 96(1), where a taxpayer (other than a partnership) is at any time in a taxation year a limited partner of a partnership, the amount, if any, by which (a) the taxpayer's share of partnership non-farming business or property losses for fiscal periods ending in the year exceeds (b) the excess, if any, of (i) the taxpayer's at-risk amount at fiscal period end over the sum of (ii) investment and clean-economy tax credits added under ss. 127(8), 127.44(11), 127.45(8), 127.48(12), 127.49(8) or 127.491(12), (iii) farming business losses, and (iv) foreign resource, CEE, CDE and COGPE shares, shall (c) not be deducted in computing income for the year, (d) not be included in computing non-capital loss for the year, and (e) be deemed to be the taxpayer's limited partnership loss in respect of the partnership for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1, and_assoc]

end rule_ITA_96_2_1

namespace rule_ITA_96_2_1_F

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1_F.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1_F x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer is a partnership and is, at any time in a taxation year, a limited partner of a partnership" = true ∧
    x.premise "Loss is from a business (other than a farming business) or from property for a fiscal period ending in the taxpayer partnership's taxation year" = true ∧
    x.candidate "Notwithstanding s. 96(1), where a taxpayer that is itself a partnership is at any time in a taxation year a limited partner of a partnership, the excess restricted loss amount computed under paras. 96(2.1)(a) and (b) is not deducted in computing income, is not included in computing non-capital loss, and, under para. 96(2.1)(f), reduces the tiered partnership's share of any loss of the lower-tier partnership for a fiscal period ending in the tiered partnership's taxation year from a business (other than a farming business) or from property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_1_F, and_assoc]

end rule_ITA_96_2_1_F

namespace rule_ITA_96_2_11

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_11.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxation year of the taxpayer ends after February 26, 2018" = true ∧
    x.premise "Paragraph (a) applies for s. 111 carryforward calculations" = true ∧
    x.premise "Paragraph (b) restores ACB after February 26, 2018 for loss reductions tied to 53(2)(c)(i) deductions" = true ∧
    x.candidate "For taxation years ending after February 26, 2018, (a) for applying s. 111, a taxpayer's non-capital loss or limited partnership loss for a preceding taxation year shall be determined as if s. 96(2.01) and para. 96(2.1)(f) had applied to taxation years ending before February 27, 2018, and (b) in computing the ACB of the taxpayer's partnership interest after February 26, 2018, there shall be added the portion of any non-capital loss reduction under para. (a) reasonably considered to relate to a loss deducted under subpara. 53(2)(c)(i)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_11, and_assoc]

end rule_ITA_96_2_11

namespace rule_ITA_96_2_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer is a limited partner of the partnership at the particular time" = true ∧
    x.premise "Paragraphs (b) and (b.1) apply only where the particular time is the end of the fiscal period of the partnership" = true ∧
    x.premise "Paragraph (c) excludes amounts deducted under subpara. 53(2)(c)(i.3) or s. 143.2" = true ∧
    x.premise "Paragraph (d) excludes amounts included in J of CCEE (66.1(6)), M of CCDE (66.2(5)), or I of CCOGPE (66.4(5)), and entitlements under (i) arm's-length ordinary-course liability insurance, (iii) death, (vi) amounts not otherwise in at-risk amount, or (vii) Reg. 6202.1(5) excluded obligations" = true ∧
    x.premise "Paragraph (e): exchange right benefit is at least FMV of the other property (otherwise than on death)" = true ∧
    x.premise "Paragraph (f): guarantee/indemnity benefit is at least unpaid loan/obligation plus all other outstanding amounts" = true ∧
    x.candidate "For the purposes of s. 96 and ss. 111, 127, 127.44, 127.45, 127.47, 127.48, 127.49 and 127.491, the at-risk amount of a limited partner at any particular time is the amount, if any, by which the total of (a) the ACB of the partnership interest (computed under s. 96(2.3) where applicable), (b) if at fiscal period end, the partner's income share under subpara. 53(1)(e)(i), and (b.1) if at fiscal period end, the subpara. 53(1)(e)(viii) amount, exceeds the total of (c) amounts owing to the partnership or a non-arm's-length person/partnership by the taxpayer or a non-arm's-length person/partnership (other than amounts deducted under 53(2)(c)(i.3) or s. 143.2), and (d) loss-reduction amounts or benefits (subject to enumerated exceptions for resource pools, arm's-length ordinary-course liability insurance, death, excluded amounts, and Reg. 6202.1(5) excluded obligations). Paragraphs (e) and (f) establish floor valuations for greater certainty (FMV of exchangeable property; total unpaid loan and outstanding amounts under a guarantee/indemnity). (Bilingual note: EN para. (f) lists 'guarantee, security or similar indemnity or covenant' whereas FR lists 'garantie, indemnité ou engagement semblable' without a separate term for 'security'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_2, and_assoc]

end rule_ITA_96_2_2

namespace rule_ITA_96_2_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer acquired the partnership interest from a transferor other than the partnership" = true ∧
    x.premise "If transferor's ACB cannot be determined, transferor's ACB is deemed equal to the sum of paras. 96(2.2)(c) and (d) immediately after the acquisition" = true ∧
    x.candidate "For the purposes of s. 96(2.2), where a taxpayer acquired a partnership interest from a transferor other than the partnership, the ACB of the interest is computed as if its cost were the lesser of (a) the taxpayer's cost otherwise determined and (b) the greater of (i) the transferor's ACB immediately before the transfer and (ii) nil; where the transferor's ACB cannot be determined, it is deemed equal to the total of paras. 96(2.2)(c) and (d) immediately after the transfer (the typed formula encodes the known-transferor-ACB branch; the undeterminable branch substitutes para. (c) + para. (d) for transferorAcb)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_3, and_assoc]

end rule_ITA_96_2_3

namespace rule_ITA_96_2_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Member's partnership interest is not an exempt interest under s. 96(2.5) at that time" = true ∧
    x.premise "Applies at the particular time or within 3 years after that time" = true ∧
    x.premise "Paragraph (a): liability limited by governing law, excluding statutory LLP shields limited to negligence, misconduct or fault of another member, employee, agent or representative" = true ∧
    x.premise "Paragraph (b): entitlement to a para. 96(2.2)(d) benefit read without subparas. (ii) and (vi)" = true ∧
    x.premise "Paragraph (c): one reason for member's existence is limiting liability and not carrying on a business (other than an investment business) in the most effective manner" = true ∧
    x.premise "Paragraph (d): agreement or arrangement to dispose of a partnership interest with one of the main reasons being avoidance of s. 96(2.4)" = true ∧
    x.defeats "limited liability partnership statutory liability shield" = false ∧
    x.candidate "For the purposes of s. 96 and ss. 111, 127, 127.44, 127.45, 127.47, 127.48, 127.49 and 127.491, a partner at a particular time is a 'limited partner' if the interest is not an exempt interest (s. 96(2.5)) and, at that time or within three years after, (a) the member's liability is limited by law (carving out statutory limited liability partnerships protecting only against another member's or employee/agent/representative's negligence, misconduct or fault), (b) the member or a non-arm's-length person is entitled to a para. 96(2.2)(d) loss-reduction benefit (read without subparas. (ii) and (vi)), (c) a reason for the member's existence is to limit liability and not to carry on a non-investment business most effectively, or (d) there is a disposition agreement/arrangement with a main reason of avoiding s. 96(2.4). (Bilingual note: EN para. (a) LLP carve-out restricts the statutory shield to liability 'only' for 'negligent acts or omissions, from misconduct or from fault', whereas FR 'actes ou omissions négligents ou de fautes' omits 'uniquement' and a separate 'misconduct' term; the narrower EN reading is the shared meaning under R. v. Daoust.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_4, and_assoc]

end rule_ITA_96_2_4

namespace rule_ITA_96_2_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Prescribed partnership interest, OR active business / rental-leasing activity continuously since immediately before February 26, 1986 without substantial capital contribution or indebtedness increase after February 25, 1986" = true ∧
    x.premise "Safe harbours (a)-(c): pre-Feb 26, 1986 written-agreement expenditure/repayment, pre-Feb 26, 1986 filed prospectus/registration statement, or non-expansion use" = true ∧
    x.premise "Paragraph (d): prospectus partnership treated as actively carrying on business until earlier of closing date and January 1, 1987" = true ∧
    x.premise "Paragraph (e): tax-consequence-conditional expenditure not satisfied or waived before June 12, 1986 is not treated as required" = true ∧
    x.candidate "For the purposes of s. 96(2.4), an 'exempt interest' in a partnership means a prescribed partnership interest or an interest in a partnership continuously carrying on an active business or rental/leasing income activity since immediately before February 26, 1986 with no substantial post-February 25, 1986 capital contribution or indebtedness increase, subject to safe harbours in paras. (a)-(c) (pre-February 26, 1986 written agreements, pre-February 26, 1986 prospectuses/registration statements, or non-expansion use for February 25, 1986 activity) and deeming/exclusion rules in paras. (d)-(e)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_5, and_assoc]

end rule_ITA_96_2_5

namespace rule_ITA_96_2_6

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_6.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Amount owing by taxpayer or a non-arm's-length person is repaid" = true ∧
    x.premise "Established by subsequent events or otherwise that repayment was part of a series of loans or other transactions and repayments" = true ∧
    x.candidate "For the purposes of para. 96(2.2)(c), where an amount owing by a taxpayer or a non-arm's-length person is repaid as part of a series of loans or other transactions and repayments, the amount owing is deemed not to have been repaid." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_6, and_assoc]

end rule_ITA_96_2_6

namespace rule_ITA_96_2_7

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_7.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer makes a contribution of capital to a partnership" = true ∧
    x.premise "Partnership or non-arm's-length person/partnership makes a loan to taxpayer or non-arm's-length person, or repays the capital contribution" = true ∧
    x.premise "Established by subsequent events or otherwise to be part of a series of loans or other transactions and repayments" = true ∧
    x.premise "Extent limit: deemed not made to the extent of the loan or repayment" = true ∧
    x.candidate "For the purposes of para. 96(2.2)(a), where a taxpayer contributes capital to a partnership and the partnership or a non-arm's-length person/partnership makes a loan to the taxpayer or a non-arm's-length person or repays the capital contribution as part of a series of loans or other transactions and repayments, the contribution of capital is deemed not to have been made to the extent of the loan or repayment." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_2_7, and_assoc]

end rule_ITA_96_2_7

namespace rule_ITA_96_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer was a member of the partnership at any time in the fiscal period" = true ∧
    x.premise "Agreement, designation or election is under one of the enumerated provisions relevant to computing partnership income" = true ∧
    x.premise "Subparagraph (a)(i): must be made or executed on behalf of the taxpayer and each other person who was a member during the fiscal period" = true ∧
    x.premise "Subparagraph (a)(ii): taxpayer must have had authority to act for the partnership" = true ∧
    x.candidate "Where a member of a partnership makes or executes an agreement, designation or election under any of the listed provisions (including ss. 10.1(1), 13(4)/(4.2)/(16), 18.2(1) excluded interest, 20(9), 21(1)-(4), 22, 29(1), 34, 37(8)(a)(ii)(B), 44(1)/(6), 50(1), 80(5)/(9)-(11), 80.04, 86.1(2), 88(3.1)/(3.3)/(3.5), 90(3), 95(4) relevant cost base, 97(2), 139.1(16)/(17), 249.1(4)/(6)) that would otherwise be valid, (a) it is not valid unless made/executed on behalf of all members during the fiscal period by a taxpayer with authority to act for the partnership, (b) if valid, every other member during the fiscal period is deemed to have made or executed it, and (c) notwithstanding para. (a), any deemed agreement, designation or election under para. (b) is deemed valid for that other person." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_3, and_assoc]

end rule_ITA_96_3

namespace rule_ITA_96_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayers making an election under s. 97(2) or 98(3)" = true ∧
    x.premise "Election is under s. 97(2) or s. 98(3)" = true ∧
    x.premise "Deadline is the earliest day on or before which any electing taxpayer is required to file a return under s. 150 for the taxation year of the transaction" = true ∧
    x.performed "Any election under s. 97(2) or s. 98(3) shall be made on or before the earliest filing-due day under s. 150 of any taxpayer making the election for the taxation year in which the transaction occurred." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_4, and_assoc]

end rule_ITA_96_4

namespace rule_ITA_96_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "taxpayers late-filing a s. 97(2) or 98(3) election within 3 years" = true ∧
    x.premise "Election under s. 97(2) or 98(3) was not made on or before the s. 96(4) deadline" = true ∧
    x.premise "The s. 96(4) deadline was after May 6, 1974" = true ∧
    x.premise "Made in prescribed form on or before the day that is 3 years after the s. 96(4) deadline" = true ∧
    x.premise "Estimate of the s. 96(6) penalty paid when the election is made" = true ∧
    x.invoked "Where a s. 97(2) or s. 98(3) election was not made by the s. 96(4) deadline (after May 6, 1974), it is deemed to have been made on time if, on or before the day that is 3 years after that deadline, (a) the election is made in prescribed form and (b) an estimate of the late-filing penalty is paid when the election is made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5, and_assoc]

end rule_ITA_96_5

namespace rule_ITA_96_5_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "In the opinion of the Minister, circumstances are just and equitable" = true ∧
    x.premise "Paragraph (a): s. 97(2) or 98(3) election after 3 years past s. 96(4) deadline; or Paragraph (b): amendment of a s. 97(2) election" = true ∧
    x.premise "Paragraph (c): election or amended election made in prescribed form" = true ∧
    x.premise "Paragraph (d): estimate of the penalty paid when made" = true ∧
    x.invoked "Where in the Minister's opinion the circumstances are just and equitable to (a) permit a s. 97(2) or 98(3) election to be made more than 3 years after the s. 96(4) deadline or (b) permit a s. 97(2) election to be amended, the election or amended election is deemed made on the s. 96(4) deadline if (c) made in prescribed form and (d) an estimate of the penalty is paid when made; on an amendment, the prior election is deemed not to have been effective." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_5_1, and_assoc]

end rule_ITA_96_5_1

namespace rule_ITA_96_6_A

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_A.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer making a late or amended s. 97(2) election" = true ∧
    x.premise "Late or amended election is made under s. 97(2) pursuant to para. 96(5)(a) or 96(5.1)(c)" = true ∧
    x.premise "Months counted include each month or part of a month from the s. 96(4) deadline to the filing day" = true ∧
    x.incident "For a late or amended election under s. 97(2) referred to in para. 96(5)(a) or 96(5.1)(c), the penalty is the lesser of (i) 1/4 of 1% per month (or part of a month) from the s. 96(4) deadline to the filing day of the excess of the property's FMV at disposition over the agreed amount, and (ii) $100 per month (or part of a month) during that period, not exceeding $8,000. (Bilingual note: EN period 'commencing with the day on or before which the election is required' vs FR 'commençant au plus tard le jour où le paragraphe (4) exigerait que ce choix soit fait'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_A, and_assoc]

end rule_ITA_96_6_A

namespace rule_ITA_96_6_B

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_B.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the persons making a late s. 98(3) election" = true ∧
    x.premise "Late election is made under s. 98(3) pursuant to para. 96(5)(a) or 96(5.1)(c)" = true ∧
    x.premise "Months counted include each month or part of a month from the s. 96(4) deadline to the filing day" = true ∧
    x.incident "For a late election under s. 98(3) referred to in para. 96(5)(a) or 96(5.1)(c), the penalty is the lesser of (i) 1/4 of 1% per month (or part of a month) from the s. 96(4) deadline to the filing day of the excess of total money and FMV of partnership property received as consideration over total proceeds of disposition determined under para. 98(3)(a), and (ii) $100 per month (or part of a month) during that period, not exceeding $8,000. (Bilingual note: EN period 'commencing with the day' vs FR 'commençant au plus tard le jour'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_6_B, and_assoc]

end rule_ITA_96_6_B

namespace rule_ITA_96_7_MIN

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_MIN.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_MIN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.premise "Election or amended election referred to in para. 96(5)(a) or 96(5.1)(c)" = true ∧
    x.performed "The Minister shall, with all due dispatch, examine each late or amended election referred to in para. 96(5)(a) or 96(5.1)(c), assess the penalty payable and send a notice of assessment to the taxpayer or persons." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_MIN, and_assoc]

end rule_ITA_96_7_MIN

namespace rule_ITA_96_7_PAY

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_PAY.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_PAY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the taxpayer or electing persons" = true ∧
    x.premise "Penalty has been assessed under s. 96(7)" = true ∧
    x.performed "The taxpayer or electing persons shall pay forthwith to the Receiver General the amount, if any, by which the penalty assessed under s. 96(7) exceeds the total of all amounts previously paid on account of that penalty." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_7_PAY, and_assoc]

end rule_ITA_96_7_PAY

namespace rule_ITA_96_8

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_8.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A person resident in Canada becomes a member of a partnership, or an existing member becomes resident in Canada" = true ∧
    x.premise "Immediately before that time, no member of the partnership is resident in Canada" = true ∧
    x.premise "Applies for computing partnership income for fiscal periods ending after that time" = true ∧
    x.premise "Paragraph (a) excludes taxable Canadian property; paragraph (b) excludes inventory of a business carried on in Canada and taxable Canadian property; paragraph (c) excludes inventory of a business carried on in Canada and taxable Canadian property" = true ∧
    x.candidate "Where a Canadian resident becomes a member of a partnership, or a partner becomes resident in Canada, and immediately before that time no member was resident in Canada, then for computing partnership income for fiscal periods ending after that time: (a) for depreciable property (other than taxable Canadian property), no pre-entry amounts enter A, C, D or F–I of UCC (s. 13(21)), and property held at that time is deemed acquired immediately after at a capital cost equal to the lesser of FMV and capital cost otherwise determined; (b) for non-Canadian-business inventory or non-TCP non-depreciable capital property held at that time, cost is deemed immediately after to be the lesser of FMV and cost otherwise determined; and (c) any pre-entry disposition loss (other than Canadian-business inventory or TCP) is deemed nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_8, and_assoc]

end rule_ITA_96_8

namespace rule_ITA_96_9

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_9.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_9 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): reasonably considered that one of the main reasons a partner is resident in Canada is to avoid s. 96(8)" = true ∧
    x.premise "Paragraph (b): a particular partnership is a member of another partnership at that time" = true ∧
    x.candidate "For applying s. 96(8) and s. 96(9), (a) where one of the main reasons a member of a partnership is resident in Canada is to avoid s. 96(8), that member is deemed not to be resident in Canada, and (b) for tiered partnerships, where a particular (upper-tier) partnership is a member of another (lower-tier) partnership, each person or partnership that is, becomes, or ceases to be a member of the particular (upper-tier) partnership is deemed to be, become, or cease to be a member of that other (lower-tier) partnership at the same time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_96_9, and_assoc]

end rule_ITA_96_9

namespace rule_ITA_97_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Acquisition occurs after 1971" = true ∧
    x.premise "Transferor taxpayer is, immediately after the acquisition, a member of the partnership" = true ∧
    x.candidate "Where after 1971 a partnership acquires property from a taxpayer who was immediately after that time a member of the partnership, the partnership is deemed to have acquired the property at fair market value and the taxpayer is deemed to have disposed of it for proceeds equal to that fair market value." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_1, and_assoc]

end rule_ITA_97_1

namespace rule_ITA_97_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer and all other members of a Canadian partnership" = true ∧
    x.premise "Property is capital property, Canadian resource property, foreign resource property or inventory (excluding an eligible derivative under s. 10.1(5) where s. 10.1(6) applies)" = true ∧
    x.premise "Partnership is immediately after the disposition a Canadian partnership of which the taxpayer is a member" = true ∧
    x.premise "Taxpayer and all other members of the partnership jointly elect in prescribed form within the s. 96(4) time" = true ∧
    x.premise "Paragraph (c): 60-month taxable Canadian property taint if transferred property was taxable Canadian property" = true ∧
    x.defeats "97(3)" = false ∧
    x.defeats "13(21.2)" = false ∧
    x.invoked "Notwithstanding any other provision of the Act other than s. 97(3) and s. 13(21.2), where a taxpayer disposes of capital property, Canadian or foreign resource property, or inventory (excluding a s. 10.1(5) eligible derivative if s. 10.1(6) applies) to a partnership that is immediately after a Canadian partnership of which the taxpayer is a member, and all members jointly elect in prescribed form within the s. 96(4) deadline, (a) paras. 85(1)(a) to (f) apply with partnership terminology substitutions, (b) ACB adjustments apply under ITA-97-2-B1 and ITA-97-2-B2, and (c) if the transferred property was taxable Canadian property, the partnership interest received is deemed taxable Canadian property for 60 months after the disposition." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2, and_assoc]

end rule_ITA_97_2

namespace rule_ITA_97_2_B1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the electing taxpayer" = true ∧
    x.premise "Valid election under s. 97(2) applies to the disposition" = true ∧
    x.performed "On a valid s. 97(2) rollover, in computing at any time after the disposition the ACB of the taxpayer's partnership interest immediately after the disposition, there shall be added the amount, if any, by which the taxpayer's proceeds of disposition of the property exceed the FMV at disposition of non-partnership-interest consideration received." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B1, and_assoc]

end rule_ITA_97_2_B1

namespace rule_ITA_97_2_B2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the electing taxpayer" = true ∧
    x.premise "Valid election under s. 97(2) applies to the disposition" = true ∧
    x.performed "On a valid s. 97(2) rollover, in computing at any time after the disposition the ACB of the taxpayer's partnership interest immediately after the disposition, there shall be deducted the amount, if any, by which the FMV at disposition of non-partnership-interest consideration received exceeds the FMV of the disposed property at disposition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_2_B2, and_assoc]

end rule_ITA_97_2_B2

namespace rule_ITA_97_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): series includes control acquisition of subsidiary by parent, 88(1) wind-up or 87(11) amalgamation, and 88(1)(d) designation on a partnership interest" = true ∧
    x.premise "Paragraph (b): disposition occurs after acquisition of control of the subsidiary" = true ∧
    x.premise "Paragraph (c): property is in clauses (A)-(C) of B in 88(1)(d)(ii.1), or a partnership interest directly/indirectly holding such property" = true ∧
    x.premise "Paragraph (d): subsidiary is the taxpayer or had a direct or indirect interest in the taxpayer before the disposition" = true ∧
    x.defeats "97(2)" = false ∧
    x.candidate "Subsection 97(2) does not apply to a disposition of property to a partnership if, as part of a series including an acquisition of control of a taxable Canadian corporation (subsidiary) by another (parent), a s. 88(1) wind-up or s. 87(11) vertical amalgamation, and a para. 88(1)(d) bump designation on a partnership interest, the disposition occurs after control acquisition, involves property described in clauses (A)-(C) of B in subpara. 88(1)(d)(ii.1) (or a partnership interest holding such property), and the subsidiary is or holds a direct or indirect interest in the taxpayer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_3, and_assoc]

end rule_ITA_97_3

namespace rule_ITA_97_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 97(2) applied to acquisition of depreciable property by partnership from a taxpayer who was immediately after a member" = true ∧
    x.premise "Capital cost to the taxpayer exceeds the taxpayer's proceeds of disposition" = true ∧
    x.candidate "Where s. 97(2) applies to a partnership's acquisition of depreciable property from a partner and the partner's capital cost exceeds the proceeds of disposition, for ss. 13 and 20 and CCA regulations under para. 20(1)(a), (a) the partnership's capital cost is deemed equal to the partner's capital cost and (b) the excess is deemed previously allowed as CCA to the partnership." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_4, and_assoc]

end rule_ITA_97_4

namespace rule_ITA_97_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 97(2) applied to acquisition of depreciable property by partnership from an individual" = true ∧
    x.premise "Cost of property to the individual was included in computing an amount under para. 8(1)(r) or (s)" = true ∧
    x.premise "Individual's original cost (without reference to s. 8(7)) exceeds proceeds of disposition" = true ∧
    x.candidate "Where s. 97(2) applies to a partnership's acquisition of depreciable property from an individual whose cost was included in computing an apprentice/tradesperson tool deduction under para. 8(1)(r) or (s), and the individual's original cost (ignoring s. 8(7)) exceeds the individual's proceeds of disposition, (a) the partnership's capital cost is deemed equal to the individual's original cost and (b) the excess is deemed previously deducted by the partnership under para. 20(1)(a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_97_5, and_assoc]

end rule_ITA_97_5

namespace rule_ITA_98_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Partnership would otherwise be regarded as having ceased to exist after 1971" = true ∧
    x.premise "Applies until all partnership property and substituted property has been distributed to the persons entitled by law to receive it" = true ∧
    x.candidate "For the purposes of the Act, where but for s. 98(1) a partnership would after 1971 be regarded as having ceased to exist, (a) until all partnership property and substituted property has been distributed to the persons entitled by law, the partnership is deemed not to have ceased to exist and each former partner is deemed not to have ceased to be a partner, and (b) each person's right to share in that property is deemed to be an interest in the partnership." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1, and_assoc]

end rule_ITA_98_1

namespace rule_ITA_98_1_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Partnership is continued under s. 98(1)" = true ∧
    x.premise "Measured at the end of a fiscal period of the partnership" = true ∧
    x.premise "Total s. 53(2) deductions exceed cost plus total s. 53(1) additions" = true ∧
    x.candidate "Notwithstanding s. 40(3), where a partnership is continued by s. 98(1) and at the end of a fiscal period the total s. 53(2) ACB deductions for a partnership interest exceed the sum of the interest's cost and total s. 53(1) ACB additions, the excess is deemed to be a gain of the taxpayer for the taxation year including that fiscal period end from a disposition of the interest at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_C, and_assoc]

end rule_ITA_98_1_C

namespace rule_ITA_98_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Disposition occurs after 1971" = true ∧
    x.premise "Acquiring taxpayer was immediately before the disposition a member of the partnership" = true ∧
    x.defeats "98(3)" = false ∧
    x.defeats "98(5)" = false ∧
    x.defeats "85(3)" = false ∧
    x.candidate "Subject to ss. 98(3), 98(5) and 85(3), where after 1971 a partnership disposes of property to a taxpayer who was immediately before that time a member of the partnership, the partnership is deemed to have disposed of the property for FMV proceeds and the taxpayer is deemed to have acquired it at FMV." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2, and_assoc]

end rule_ITA_98_2

namespace rule_ITA_98_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "all former members of a dissolved Canadian partnership" = true ∧
    x.premise "Canadian partnership ceases to exist after 1971" = true ∧
    x.premise "All partnership property distributed to persons who were members immediately before cessation" = true ∧
    x.premise "Each member receives an identical percentage undivided interest (or civil-law undivided right) in every distributed property" = true ∧
    x.premise "Each member jointly elects in prescribed form within the s. 96(4) time" = true ∧
    x.premise "Subject to s. 98(4) (does not apply where s. 98(5) or 85(3) applies)" = true ∧
    x.invoked "Where after 1971 a Canadian partnership ceases to exist and distributes all its property to its former members so each holds an equal percentage undivided interest or civil-law undivided right in every distributed property, and all former members jointly elect in prescribed form within the s. 96(4) deadline, (a) each person's proceeds of disposition of the partnership interest are the greater of ACB immediately before cessation and money received plus the person's percentage of partnership cost amounts; (b) each person's cost of each undivided interest is the person's percentage of the partnership's cost amount plus any para. (c) bump; (e) depreciable property historical capital cost and deemed prior CCA carry over proportionately; and (f) the partnership is deemed to dispose of each property at its cost amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3, and_assoc]

end rule_ITA_98_3

namespace rule_ITA_98_3_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property is capital property (other than depreciable property, including leasehold interests and options excluded by s. 98(7)) of the partnership" = true ∧
    x.premise "Subparagraph (c)(i): designated bump per property cannot exceed excess of partner's percentage of FMV over percentage of cost amount" = true ∧
    x.premise "Subparagraph (c)(i.1): where property is an interest in another partnership, percentage of FMV is deemed A − B to strip appreciation from underlying depreciable, resource, or non-capital property" = true ∧
    x.premise "Subparagraph (c)(ii): aggregate designated bumps across all eligible capital properties cannot exceed the subpara. (b)(ii) excess" = true ∧
    x.candidate "Under a s. 98(3) dissolution rollover, where a partner's ACB exceeds money plus share of cost amounts (subpara. (b)(ii) excess), the partner may designate a bump on non-depreciable capital property not exceeding (i) the excess of the partner's percentage of FMV over percentage of cost amount and (ii) in total across all such properties, the subpara. (b)(ii) excess. Under subpara. (c)(i.1), if the distributed property is an interest in another partnership, the partner's percentage of FMV is deemed reduced by the formula A − B, where A is the unadjusted percentage of FMV and B is the portion of appreciation attributable to depreciable property, Canadian/foreign resource property, or non-capital/non-resource property held directly or indirectly by that other partnership. (By ITA s. 257, A − B is floored at zero when negative. Bilingual divergence in element B of s. 98(3)(c)(i.1): EN compares 'the person's percentage of the fair market value' against 'the person's percentage of the cost amount', whereas FR compares 'son pourcentage de la juste valeur marchande' against 'le coût indiqué' of the whole property without multiplying by the person's percentage.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_3_C, and_assoc]

end rule_ITA_98_3_C

namespace rule_ITA_98_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 98(5) or subsection 85(3) applies" = true ∧
    x.defeats "98(3)" = false ∧
    x.candidate "Subsection 98(3) is not applicable in any case in which subsection 98(5) or subsection 85(3) is applicable." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_4, and_assoc]

end rule_ITA_98_4

namespace rule_ITA_98_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Canadian partnership ceases to exist after 1971" = true ∧
    x.premise "Within 3 months after cessation, one (and not more than one) former member carries on the partnership business alone" = true ∧
    x.premise "Proprietor continues to use partnership property received as proceeds of disposition of the partnership interest in the course of the business" = true ∧
    x.candidate "Where after 1971 a Canadian partnership ceases to exist and within 3 months exactly one former member (the 'proprietor') carries on the partnership business alone and continues to use partnership property received as proceeds of disposition of the partnership interest, (a) the proprietor's proceeds of disposition are the greater of total ACB (own interest plus interests acquired under para. (g)) and total partnership cost amount of received property plus other proceeds, (b) the proprietor's cost of each property is its partnership cost amount plus any para. (c) bump, (e) depreciable property historical capital cost and deemed prior CCA carry over, (f) the partnership is deemed to dispose of each property at cost amount, and (g) where all other partners disposed of their interests to the proprietor, the proprietor is deemed to have acquired partnership interests rather than partnership property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5, and_assoc]

end rule_ITA_98_5

namespace rule_ITA_98_5_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property received by the proprietor is capital property (other than depreciable property, including leasehold interests and options under s. 98(7))" = true ∧
    x.premise "Subparagraph (c)(i): designated bump per property cannot exceed excess of FMV immediately after cessation over partnership cost amount immediately before" = true ∧
    x.premise "Subparagraph (c)(i.1): for a lower-tier partnership interest, FMV is deemed A − B stripping appreciation from underlying depreciable, resource, or non-capital property" = true ∧
    x.premise "Subparagraph (c)(ii): total designated bumps across all eligible capital properties cannot exceed subpara. (b)(ii) excess" = true ∧
    x.candidate "Under a s. 98(5) sole-proprietorship continuation rollover, where the proprietor's total ACB exceeds cost amounts plus other proceeds (subpara. (b)(ii) excess), the proprietor may designate a bump on non-depreciable capital property capped per property at FMV minus partnership cost amount and in aggregate at the subpara. (b)(ii) excess. Under subpara. (c)(i.1), for a membership interest in another partnership, FMV is deemed determined by A − B stripping appreciation attributable to depreciable, resource, or non-capital/non-resource property held directly or indirectly by that other partnership. (By ITA s. 257, A − B is floored at zero when negative.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_5_C, and_assoc]

end rule_ITA_98_5_C

namespace rule_ITA_98_6

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_6.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Predecessor is a Canadian partnership that ceases to exist after 1971" = true ∧
    x.premise "All property of the predecessor partnership is transferred at or before cessation to another Canadian partnership" = true ∧
    x.premise "The only members of the new partnership were members of the predecessor partnership" = true ∧
    x.candidate "Where a Canadian partnership (predecessor) ceases to exist after 1971 and at or before that time all its property is transferred to another Canadian partnership (new partnership) whose only members were members of the predecessor partnership, the new partnership is deemed a continuation of the predecessor and each member's interest in the new partnership is deemed a continuation of the member's interest in the predecessor." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_6, and_assoc]

end rule_ITA_98_6

namespace rule_ITA_98_7

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_7 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of paragraphs 98(3)(c) and 98(5)(c), a leasehold interest in a depreciable property and an option to acquire a depreciable property are depreciable properties." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_7, and_assoc]

end rule_ITA_98_7

namespace rule_ITA_98_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer ceased to be a member of a partnership after 1971" = true ∧
    x.premise "Excludes rights under a s. 96(1.1) income-share agreement" = true ∧
    x.premise "Paragraph (b): full satisfaction before end of fiscal period defers deemed disposition to end of fiscal period" = true ∧
    x.premise "Paragraph (d)(i): if residual interest arises by para. (b), deemed non-member except for ss. 110.1(4) and 118.1(8); (d)(ii): in any other case, deemed non-member except for s. 85(3)" = true ∧
    x.defeats "70" = false ∧
    x.defeats "110.6" = false ∧
    x.defeats "128.1" = false ∧
    x.candidate "Where after 1971 a taxpayer ceases to be a member of a partnership, (a) until all rights to receive partnership property in satisfaction of the partnership interest (other than a s. 96(1.1) income-share right) are satisfied in full, the interest ('residual interest') is, subject to ss. 70, 110.6 and 128.1 and notwithstanding any other section, deemed not disposed of and to continue as a partnership interest; (b) if all rights are satisfied before fiscal period end, disposition is deferred until fiscal period end notwithstanding para. (a); and (d) the holder of a residual interest is deemed not to be a member of the partnership (except for ss. 110.1(4) and 118.1(8) under para. (b), or except for s. 85(3) in any other case)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1, and_assoc]

end rule_ITA_98_1_1

namespace rule_ITA_98_1_1_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer holds a residual interest under s. 98.1(1)" = true ∧
    x.premise "Measured at the end of a fiscal period of the partnership" = true ∧
    x.candidate "Notwithstanding s. 40(3), where at the end of a partnership fiscal period the total s. 53(2) ACB deductions in respect of a residual interest exceed the cost of the residual interest plus total s. 53(1) additions, the excess is deemed to be a gain of the taxpayer for the taxation year including that time from a disposition of the residual interest at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_1_C, and_assoc]

end rule_ITA_98_1_1_C

namespace rule_ITA_98_1_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Original partnership has ceased to exist or would have ceased to exist but for s. 98(1)" = true ∧
    x.premise "Taxpayer held para. 98.1(1)(a) rights at that time" = true ∧
    x.premise "Members of another partnership agree to satisfy all or part of those rights" = true ∧
    x.candidate "Where an original partnership has ceased to exist (or would have ceased to exist but for s. 98(1)) while a taxpayer held para. 98.1(1)(a) residual rights and the members of another partnership agree to satisfy all or part of those rights, that other partnership is deemed to be a continuation of the original partnership for para. 98.1(1)(a)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_1_2, and_assoc]

end rule_ITA_98_1_2

namespace rule_ITA_98_2_DEATH

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2_DEATH.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2_DEATH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Acquisition occurs by virtue of the death of an individual" = true ∧
    x.premise "Section 98.1 applied to the partnership interest immediately before death" = true ∧
    x.defeats "43" = false ∧
    x.candidate "Where by virtue of an individual's death a taxpayer acquires a partnership interest to which s. 98.1 applied immediately before death, (a) the taxpayer is deemed to have acquired a right to receive partnership property and not a partnership interest, (b) at a cost equal to the deceased's proceeds of disposition under para. 70(5)(a) or (6)(d), and (c) section 43 does not apply to the right." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_98_2_DEATH, and_assoc]

end rule_ITA_98_2_DEATH

namespace rule_ITA_99_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Partnership would have ceased to exist at the particular time if the Act were read without reference to s. 98(1)" = true ∧
    x.defeats "99(2)" = false ∧
    x.candidate "Subject to s. 99(2), if at any particular time in a partnership's fiscal period the partnership would, if the Act were read without reference to s. 98(1), have ceased to exist, the fiscal period is deemed to have ended immediately before the time that is immediately before that particular time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_1, and_assoc]

end rule_ITA_99_1

namespace rule_ITA_99_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an individual who was a member of a terminated partnership" = true ∧
    x.premise "Member is an individual" = true ∧
    x.premise "Partnership has ceased to exist or would have ceased to exist but for s. 98(1)" = true ∧
    x.premise "Subsection 249.1(4) does not apply in respect of the partnership" = true ∧
    x.premise "Election must satisfy validity gates in ss. 99(3) and 99(4)" = true ∧
    x.invoked "Where an individual was a member of a partnership that has or would (but for s. 98(1)) have ceased to exist during a fiscal period, for computing the individual's income the individual may elect (if s. 249.1(4) does not apply to the partnership) that the fiscal period be deemed to have ended immediately before the time when it would have ended had the partnership not ceased to exist." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_2, and_assoc]

end rule_ITA_99_2

namespace rule_ITA_99_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Individual must be resident in Canada at the deemed fiscal period end under s. 99(2)" = true ∧
    x.defeats "99(2)" = false ∧
    x.candidate "An election under s. 99(2) is not valid unless the individual was resident in Canada at the time when the partnership's fiscal period would, if the election were valid, be deemed to have ended." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_3, and_assoc]

end rule_ITA_99_3

namespace rule_ITA_99_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Individual elects ITAR multi-fiscal-period rules for the taxation year in which the fiscal period would otherwise have ended" = true ∧
    x.defeats "99(2)" = false ∧
    x.candidate "An election under s. 99(2) is not valid if, for the individual's taxation year in which the fiscal period would otherwise have ended (but would not end if the s. 99(2) election were valid), the individual elects to apply the ITAR multi-fiscal-period rules." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_99_4, and_assoc]

end rule_ITA_99_4

namespace rule_ITA_100_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer disposes of an interest in a partnership as part of a transaction, event or series" = true ∧
    x.premise "An interest in the partnership is acquired by a person or partnership described in paras. 100(1.1)(a)-(d)" = true ∧
    x.premise "Subject to de minimis (s. 100(1.2)) and Canadian permanent establishment non-resident exception (s. 100(1.3))" = true ∧
    x.candidate "If as part of a transaction, event or series a taxpayer disposes of a partnership interest and an interest in the partnership is acquired by a person or partnership described in any of paras. 100(1.1)(a) to (d), then notwithstanding para. 38(a), the taxpayer's taxable capital gain from the disposition is deemed to be the total of (a) 1/2 of the portion of the capital gain reasonably attributable to increases in value of partnership non-depreciable capital property held directly or indirectly through partnerships, and (b) the whole (100%) of the remaining portion of the capital gain." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1, and_assoc]

end rule_ITA_100_1

namespace rule_ITA_100_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): s. 149 tax-exempt person" = true ∧
    x.premise "Paragraph (b): non-resident person" = true ∧
    x.premise "Paragraph (c): another partnership (tested at the time of its acquisition by the other partnership; indirect look-through through one or more partnerships to tax-exempt, non-resident, or Canadian-resident non-MFT trust with >10% tax-exempt/non-MFT-trust beneficiary FMV)" = true ∧
    x.premise "Paragraph (d): Canadian-resident non-MFT trust (look-through to tax-exempt, partnership with >10% direct/indirect tax-exempt/non-MFT-trust FMV, or non-MFT trust with >10% tax-exempt/partnership/non-MFT-trust FMV)" = true ∧
    x.premise "In ss. 100(1.1) and (1.2), 'interest as a beneficiary' has the s. 108(1) meaning (beneficiary)" = true ∧
    x.defeats "100(1.2)" = false ∧
    x.defeats "100(1)" = false ∧
    x.candidate "Subject to s. 100(1.2), s. 100(1) applies to a disposition of a partnership interest if acquired by (a) a s. 149 tax-exempt person, (b) a non-resident person, (c) another partnership to the extent the interest can reasonably be considered held at the time of its acquisition by the other partnership, indirectly through one or more partnerships, by a s. 149 tax-exempt, a non-resident, or a non-MFT Canadian-resident trust in which tax-exempts or non-MFT trusts hold (directly or indirectly through partnerships) >10% of total beneficiary interest FMV, or (d) a non-MFT Canadian-resident trust to the extent it has a s. 149 tax-exempt beneficiary, a partnership in which tax-exempts/non-MFT trusts hold (directly or indirectly through partnerships) >10% of total interest FMV, or another non-MFT trust in which tax-exempts/partnerships/non-MFT trusts hold >10% of total beneficiary interest FMV." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_1, and_assoc]

end rule_ITA_100_1_1

namespace rule_ITA_100_1_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Acquirer is a partnership or trust described in para. 100(1.1)(c) or (d)" = true ∧
    x.premise "Acquirer is not a discretionary trust" = true ∧
    x.premise "Extent to which s. 100(1) would otherwise apply does not exceed 10% of the taxpayer's interest" = true ∧
    x.defeats "100(1)" = false ∧
    x.candidate "Subsection 100(1) does not apply to a disposition of a partnership interest to a partnership or trust described in para. 100(1.1)(c) or (d) — other than a discretionary trust where income or capital distributions depend on the exercise or non-exercise of any discretionary power — if the extent to which s. 100(1) would otherwise apply under s. 100(1.1) does not exceed 10% of the taxpayer's interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_2, and_assoc]

end rule_ITA_100_1_2

namespace rule_ITA_100_1_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Disposition is to a non-resident person under para. 100(1.1)(b)" = true ∧
    x.premise "Partnership property used immediately before and immediately after acquisition in carrying on business through one or more Canadian permanent establishments" = true ∧
    x.premise "FMV of such property is at least 90% of total FMV of all partnership property" = true ∧
    x.defeats "100(1)" = false ∧
    x.candidate "Subsection 100(1) does not apply to a disposition of a partnership interest to a non-resident person (para. 100(1.1)(b)) if (a) partnership property is used immediately before and after acquisition in carrying on business through one or more permanent establishments in Canada and (b) the total FMV of that property is at least 90% of the total FMV of all partnership property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_3, and_assoc]

end rule_ITA_100_1_3

namespace rule_ITA_100_1_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Reasonable to conclude one of the purposes of a dilution, reduction or alteration was to avoid s. 100(1)" = true ∧
    x.premise "Same transaction, event or series includes acquisition, increase or alteration of a partnership interest by a para. 100(1.1)(a)-(d) person or partnership" = true ∧
    x.defeats "100(1.5)" = false ∧
    x.candidate "Subsection 100(1.5) applies in respect of a taxpayer's partnership interest if (a) it is reasonable to conclude that one of the purposes of a dilution, reduction or alteration of the interest was to avoid s. 100(1) and (b) as part of the same transaction, event or series, a person or partnership described in paras. 100(1.1)(a)-(d) acquires, increases or alters an interest in the partnership." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_4, and_assoc]

end rule_ITA_100_1_4

namespace rule_ITA_100_1_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Triggered by s. 100(1.4)" = true ∧
    x.premise "Applies for the purposes of s. 100(1)" = true ∧
    x.candidate "Where s. 100(1.5) applies (via s. 100(1.4)), for s. 100(1) purposes: (a) the taxpayer is deemed to have disposed of a partnership interest at the time of dilution, reduction or alteration, (b) the taxpayer is deemed to have a capital gain equal to the excess of the interest's FMV immediately before over its FMV immediately after, and (c) the para. 100(1.4)(b) person or partnership is deemed to have acquired a partnership interest as part of the same series." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_1_5, and_assoc]

end rule_ITA_100_1_5

namespace rule_ITA_100_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer disposes of an interest in a partnership in a taxation year" = true ∧
    x.premise "Added in addition to the gain determined under s. 40(1)" = true ∧
    x.candidate "In computing a taxpayer's gain for a taxation year from the disposition of a partnership interest, there shall be included, in addition to the s. 40(1) gain, the amount, if any, by which (a) total s. 53(2) ACB deductions required immediately before disposition exceed (b) cost of the interest plus total s. 53(1) ACB additions (negative ACB inclusion). (Bilingual note: EN says amounts 'required by subsection 53(2) to be deducted' whereas FR says 'déductibles'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2, and_assoc]

end rule_ITA_100_2

namespace rule_ITA_100_2_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Partnership interest owned by a predecessor corporation becomes property of the new corporation on an amalgamation or merger" = true ∧
    x.premise "Predecessor corporation was not related to the new corporation" = true ∧
    x.candidate "Where on an amalgamation or merger a partnership interest owned by a predecessor corporation becomes property of the new corporation and the predecessor was not related to the new corporation, the predecessor is deemed to have disposed of the interest to the new corporation immediately before amalgamation for proceeds equal to ACB, and the new corporation is deemed to have acquired it immediately after at a cost equal to those proceeds." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_2_1, and_assoc]

end rule_ITA_100_2_1

namespace rule_ITA_100_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Acquisition occurs by virtue of an individual's death" = true ∧
    x.premise "Property was a partnership interest immediately before death (excluding interests to which s. 98.1 applied)" = true ∧
    x.premise "Taxpayer is not a member of the partnership and does not become a member by reason of the acquisition" = true ∧
    x.defeats "43" = false ∧
    x.candidate "Where by virtue of an individual's death a taxpayer acquires property that was a partnership interest immediately before death (other than a s. 98.1 residual interest) and the taxpayer is not and does not become a member of the partnership, (a) the taxpayer is deemed to have acquired a right to receive partnership property and not a partnership interest, (b) at a cost equal to the deceased's proceeds of disposition under para. 70(5)(a) or 70(6)(d), and (c) section 43 does not apply to the right." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_3, and_assoc]

end rule_ITA_100_3

namespace rule_ITA_100_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer disposes of an interest in a partnership" = true ∧
    x.premise "Partnership (directly or through tiers) holds a share of a corporation at that time" = true ∧
    x.premise "Hypothetical s. 112(3.1) dividend stop-loss reduction computed as if every partnership fiscal period ended immediately before and the share was sold at FMV" = true ∧
    x.candidate "Notwithstanding para. 39(1)(b), a taxpayer's capital loss from the disposition of a partnership interest is deemed to be the loss otherwise determined minus the total of all amounts by which the taxpayer's share of a partnership's loss on a corporate share held by a partnership at that time would have been reduced under s. 112(3.1) had every partnership's fiscal period ended immediately before and had the share been disposed of at FMV. (Encoded as unfloored sub matching the prose 'minus', since s. 257 applies to algebraic formulas; non-negativity when reductions <= loss is proved in PartnershipsTrustsProperties.lean.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_4, and_assoc]

end rule_ITA_100_4

namespace rule_ITA_100_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer previously disposed of a partnership interest or acquired a right under s. 100(3)" = true ∧
    x.premise "Payment occurs after that disposition or acquisition" = true ∧
    x.premise "Amount would have been described in subpara. 53(1)(e)(iv) had the taxpayer been a member at that time" = true ∧
    x.premise "Paid pursuant to a legal obligation of the taxpayer" = true ∧
    x.candidate "A taxpayer who pays an amount at any time in a taxation year is deemed to have a capital loss from a disposition of property for the year if (a) the taxpayer previously disposed of a partnership interest or acquired a right under s. 100(3), (b) payment is after that disposition or acquisition, (c) the amount would have been a subpara. 53(1)(e)(iv) capital contribution had the taxpayer been a partner, and (d) the amount is paid pursuant to a legal obligation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_100_5, and_assoc]

end rule_ITA_100_5

namespace rule_ITA_101

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_101.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_101 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer who was a member of a partnership that disposed of farmland" = true ∧
    x.premise "Taxpayer was a member of the partnership at the end of the partnership's taxation year in which farmland used in its farming business was disposed of" = true ∧
    x.premise "Applies to that taxation year of the taxpayer or any preceding taxation year of the taxpayer ending after 1971" = true ∧
    x.premise "Paragraph (a): loss was not deductible under s. 31" = true ∧
    x.premise "Paragraph (b): loss was not deducted in computing taxable income for that year or any preceding year" = true ∧
    x.premise "Paragraph (c): per-year loss did not exceed (taxpayer's farming loss / partnership's farming loss) × (i) taxes (other than income, profits, or transfer taxes) paid or payable by the partnership to a province or Canadian municipality in respect of the property plus (ii) interest paid or payable by the partnership pursuant to a legal obligation on borrowed money used to acquire the property or on consideration payable for the property, to the extent included in computing the partnership's farming loss" = true ∧
    x.premise "Paragraph (d): did not exceed (2 × taxpayer's taxable capital gain from the land disposition) minus prior years' farming losses already included under s. 101" = true ∧
    x.invoked "Where a taxpayer was a member of a partnership at the end of a partnership taxation year in which the partnership disposed of land used in a farming business of the partnership, the taxpayer may deduct in computing income for the taxpayer's taxation year in which the partnership year ended 1/2 of the total of eligible restricted farm losses (for that year and preceding post-1971 years) that (a) were not deductible under s. 31, (b) were not deducted in computing taxable income for that or any preceding year, (c) did not exceed the taxpayer's proportionate share of qualifying provincial/municipal property taxes and legal-obligation interest included in the partnership's farming loss, and (d) did not exceed twice the taxpayer's taxable capital gain from the farmland disposition minus prior years' losses already counted under s. 101. (The multi-year capped summation stays in prose; the 1/2 deduction factor over the aggregate eligible loss sum is carried as a typed formula.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_101, and_assoc]

end rule_ITA_101

namespace rule_ITA_102_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_102_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision J (ss. 96 to 103), 'Canadian partnership' means a partnership all of the members of which were, at any time in respect of which the expression is relevant, resident in Canada." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_102_1, and_assoc]

end rule_ITA_102_1

namespace rule_ITA_102_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_102_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision J (ss. 96 to 103), a reference to a person or a taxpayer who is a member of a particular partnership includes a reference to another partnership that is a member of the particular partnership." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_102_2, and_assoc]

end rule_ITA_102_2

namespace rule_ITA_103_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Members of a partnership have agreed to share income, loss or another tax-relevant amount in a specified proportion" = true ∧
    x.premise "The principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax that might otherwise have been or become payable under the Act" = true ∧
    x.candidate "Where members of a partnership agree to share any partnership income, loss or other tax-relevant amount in a specified proportion and the principal reason for the agreement may reasonably be considered to be the reduction or postponement of tax otherwise payable under the Act, each member's share is the amount that is reasonable having regard to all the circumstances, including the proportions agreed for profits and losses from other sources or places." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1, and_assoc]

end rule_ITA_103_1

namespace rule_ITA_103_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Two or more members of a partnership do not deal with each other at arm's length" = true ∧
    x.premise "They agree to share partnership income, loss or another tax-relevant amount" = true ∧
    x.premise "A member's agreed share is not reasonable having regard to capital invested, work performed, or other relevant factors" = true ∧
    x.candidate "Where two or more non-arm's-length members of a partnership agree to share partnership income, loss or another tax-relevant amount and any such member's share is not reasonable having regard to capital invested, work performed or other relevant factors, that share is, notwithstanding any agreement, deemed to be the amount reasonable in the circumstances. (Bilingual divergence: EN measures reasonableness having regard to capital invested or work performed 'by the members thereof' [plural, across the members], whereas FR measures against the particular member's own capital and work ['qu'il a investi', 'qu'il a accompli', singular].)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_1_1, and_assoc]

end rule_ITA_103_1_1

namespace rule_ITA_103_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of s. 103, the word 'losses' when used in the expression 'profits and losses' means losses determined without reference to other provisions of the Act." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_103_2, and_assoc]

end rule_ITA_103_2

namespace rule_ITA_104_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Reference to a trust or estate includes trustee, executor, administrator, liquidator of a succession, heir or other legal representative having ownership or control of the trust property, unless the context otherwise requires" = true ∧
    x.premise "Bare-trust carve-out: deemed not to include an arrangement acting as agent for all beneficiaries in all dealings with all trust property (except for ss. 104(1), 104(1.1), and subpara. (b)(v) / para. (k) of s. 248(1) 'disposition')" = true ∧
    x.premise "Carve-back: bare-trust exclusion does not apply if the trust is described in paras. (a) to (e.1) of s. 108(1) 'trust'" = true ∧
    x.candidate "In the Act, a reference to a trust or estate (referred to in Subdivision K as a 'trust') shall, unless the context otherwise requires, be read to include a reference to the trustee, executor, administrator, liquidator of a succession, heir or other legal representative having ownership or control of the trust property. However, except for ss. 104(1), 104(1.1), subpara. (b)(v) and para. (k) of the s. 248(1) definition 'disposition', a trust is deemed not to include a bare-trust arrangement under which the trust can reasonably be considered to act as agent for all beneficiaries with respect to all dealings with all of the trust's property, unless the trust is described in paras. (a) to (e.1) of the s. 108(1) definition 'trust'." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1, and_assoc]

end rule_ITA_104_1

namespace rule_ITA_104_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Person or partnership is beneficially interested solely because of one or more rights in paras. (a)-(e)" = true ∧
    x.premise "Applies for s. 104(1), para. 104(4)(a.4), subpara. 73(1.02)(b)(ii) and para. 107.4(1)(e)" = true ∧
    x.candidate "Notwithstanding s. 248(25), for the purposes of s. 104(1), para. 104(4)(a.4), subpara. 73(1.02)(b)(ii) and para. 107.4(1)(e), a person or partnership is deemed not to be a beneficiary under a trust at a particular time if beneficially interested solely because of (a) a right arising under a living beneficiary's will/testamentary instrument, (b) a right under intestacy law in respect of a living beneficiary, (c) a shareholder right in a corporate beneficiary, (d) a partner right in a partnership beneficiary, or (e) any combination of (a)-(d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_1_1, and_assoc]

end rule_ITA_104_1_1

namespace rule_ITA_104_4_A

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_A.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is a 'trust' for s. 104(4) under s. 108(1) (excluding unit trusts, most indefeasibly vested trusts, EOTs, and registered/employee trusts)" = true ∧
    x.premise "Property is capital property (other than depreciable property) or land included in business inventory, other than exempt property" = true ∧
    x.premise "FMV determined with reference to s. 70(5.3)" = true ∧
    x.premise "Paragraph (a): spousal/common-law partner trust created by will of a taxpayer who died after 1971 (subparas. (i), (i.1)) or created inter vivos after June 17, 1971 and qualifying at any time after 1971 (subpara. (ii), with (iii) income/capital terms), alter ego trust created after 1999 by a taxpayer aged >= 65 (subpara. (ii.1), cl. (iv)(A), unless electing out in first return), or joint spousal/common-law partner trust created after 1999 by a taxpayer aged >= 65 (subpara. (ii.1), cl. (iv)(B)-(C)) -> day of death or later death" = true ∧
    x.premise "Paragraph (a.1): pre-1972 spousal trust on Jan 1, 1993 with spouse/CLP alive on Jan 1, 1976 (will) or May 26, 1976 (inter vivos) -> later of death day and January 1, 1993" = true ∧
    x.candidate "Every trust (excluding trusts carved out by s. 108(1) 'trust' paras. (a)-(h)) is deemed at the end of the day determined under para. 104(4)(a) or (a.1) to have disposed of each non-exempt capital property (other than depreciable property) or inventory land for proceeds equal to FMV (determined with reference to s. 70(5.3)) and reacquired it immediately after at that FMV: under para. (a), the day of death (or later death) for a post-1971 spousal or common-law partner trust, alter ego trust (created after 1999 by an individual aged >= 65, unless electing out in first return under cl. (iv)(A)), or joint spousal or common-law partner trust; and under para. (a.1), the later of the spouse/common-law partner's death and January 1, 1993 for a qualifying pre-1972 spousal trust (spouse alive Jan 1, 1976 if testamentary, or May 26, 1976 if inter vivos)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_A, and_assoc]

end rule_ITA_104_4_A

namespace rule_ITA_104_4_AA

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_AA.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_AA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a.2): capital distribution reasonably concluded to be financed by a trust liability where one of the purposes of incurring the liability was to avoid Part I tax as a consequence of the death of any individual -> distribution day" = true ∧
    x.premise "Paragraph (a.3): post-Dec 17, 1999 s. 73(1) transfer (excluding subparas. 128.1(4)(b)(i)-(iii) property) where it is reasonable to conclude the property was transferred in anticipation that the taxpayer would subsequently cease to reside in Canada, and the taxpayer ceases to reside in Canada -> first day of ceasing residence" = true ∧
    x.premise "Paragraph (a.4): transfer by a taxpayer who is an individual (other than a trust) under s. 73 or s. 107.4(3) with no change in beneficial ownership and no other person or partnership holding any absolute or contingent right as a beneficiary (per s. 104(1.1)) -> day of transferor's death" = true ∧
    x.candidate "Every trust is also deemed to dispose of and reacquire non-exempt non-depreciable capital property and inventory land at FMV (with reference to s. 70(5.3)) at the end of the day determined under para. 104(4)(a.2), (a.3) or (a.4): under (a.2), the day of a capital-interest distribution reasonably concluded to be financed by a trust liability where one of the purposes of incurring the liability was to avoid Part I tax as a consequence of an individual's death (with a day deemed to end immediately after each distribution); under (a.3), the first day on which a transferor ceases to reside in Canada after transferring non-128.1(4)(b)(i)-(iii) property after December 17, 1999 under s. 73(1) where it is reasonable to conclude the transfer was made in anticipation of ceasing to reside in Canada (with a day deemed to end immediately after ceasing residence); and under (a.4), the day of death of an individual (other than a trust) who transferred property under s. 73 or s. 107.4(3) with no change in beneficial ownership and no other absolute or contingent beneficiary (determined with s. 104(1.1))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_AA, and_assoc]

end rule_ITA_104_4_AA

namespace rule_ITA_104_4_21YR

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_21YR.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_21YR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (b): 21 years after latest of Jan 1, 1972, trust creation day, and any para. (a), (a.1) or (a.4) day" = true ∧
    x.premise "Paragraph (c): every 21 years after any prior s. 104(4) disposition day other than paras. (a)-(a.4)" = true ∧
    x.premise "Subject to transfer anti-avoidance acceleration under s. 104(5.8)" = true ∧
    x.candidate "Under the 21-year deemed disposition rule, every trust (not excluded by s. 108(1) 'trust') is deemed to dispose of and reacquire non-exempt non-depreciable capital property and inventory land at FMV (with reference to s. 70(5.3)) at the end of: (b) the day that is 21 years after the latest of (i) January 1, 1972, (ii) the day the trust was created, and (iii) where applicable, the day determined under para. (a), (a.1) or (a.4); and (c) every subsequent day that is 21 years after any prior deemed disposition day under s. 104(4) (other than a day under paras. (a) to (a.4))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_4_21YR, and_assoc]

end rule_ITA_104_4_21YR

namespace rule_ITA_104_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Triggered at the end of each day determined under s. 104(4)" = true ∧
    x.premise "Property is non-exempt depreciable property of a prescribed class of the trust" = true ∧
    x.premise "Paragraph (a): preserves historical capital cost and deems prior CCA if actual capital cost > FMV" = true ∧
    x.premise "Paragraphs (b)-(c): prevents double counting of recapture between the s. 104(5) time and year-end" = true ∧
    x.candidate "At the end of each s. 104(4) day, every trust is deemed to dispose of each non-exempt depreciable property of a prescribed class for FMV proceeds and reacquire it immediately after at a deemed capital cost equal to FMV, except that (a) where actual capital cost exceeds deemed capital cost, actual capital cost carries over and the excess is deemed previously allowed as CCA under para. 20(1)(a), (b) s. 13(1) recapture is tested at the s. 104(5) disposition time, and (c) recapture included on that day is treated as prior-year s. 13 income when computing year-end s. 13(1) recapture." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5, and_assoc]

end rule_ITA_104_5

namespace rule_ITA_104_5_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust holds an interest in a NISA Fund No. 2 transferred in circumstances to which para. 70(6.1)(b) applied" = true ∧
    x.premise "Triggered at the end of the day of death of the spouse or common-law partner" = true ∧
    x.candidate "Every trust holding an interest in a NISA Fund No. 2 transferred under para. 70(6.1)(b) is deemed, at the end of the day on which the spouse or common-law partner referred to in para. 70(6.1)(b) dies, to have been paid an amount out of the fund equal to the balance in the fund at the end of that day." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_1, and_assoc]

end rule_ITA_104_5_1

namespace rule_ITA_104_5_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust owns non-exempt Canadian resource property or foreign resource property at the end of a s. 104(4) day" = true ∧
    x.premise "Paragraph (a) creates a notional old/new taxation year split for resource pool calculations" = true ∧
    x.premise "Paragraph (b) requires income inclusion of para. 59(3.2)(c)/(c.1) amounts and deduction of s. 66(4) amount in the actual taxation year" = true ∧
    x.candidate "Where at the end of a s. 104(4) day a trust owns non-exempt Canadian or foreign resource property, (a) for specified resource provisions (ss. 59(1), 59(3.2)(c)/(c.1), 66(4), 66.2(1)/(5), 66.21(1), 66.4(1)/(5)), the trust is deemed to have an old taxation year ending at day-end and a new year beginning immediately after, disposing of each resource property at FMV and reacquiring it at FMV, and (b) for the actual taxation year including that day, the trust shall include the amount, if any, determined under para. 59(3.2)(c) and the amount, if any, under para. 59(3.2)(c.1), and deduct the amount, if any, determined under s. 66(4) for the old taxation year (each deemed included/deducted in a preceding taxation year for pool continuity)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_2, and_assoc]

end rule_ITA_104_5_2

namespace rule_ITA_104_5_8

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_8.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Capital property, land in inventory, Canadian resource property or foreign resource property transferred from transferor trust to transferee trust" = true ∧
    x.premise "Transfer occurs under s. 107(2), s. 107.4(3), or para. (f) of s. 248(1) 'disposition'" = true ∧
    x.premise "Exemptions (b)-(b.3): matching-type transfers (spousal to spousal, alter ego to alter ego, joint spousal to joint spousal, para. (4)(a.4) to para. (4)(a.4)) while the measuring individual/spouse is alive" = true ∧
    x.defeats "104(5.8)" = false ∧
    x.defeats "104(4)(a)" = false ∧
    x.defeats "104(4)(a.2)" = false ∧
    x.defeats "104(4)(b)" = false ∧
    x.defeats "104(5)" = false ∧
    x.defeats "104(5.1)" = false ∧
    x.defeats "104(5.2)" = false ∧
    x.candidate "Anti-avoidance trust-to-trust transfer rule: where capital property, inventory land, or resource property is transferred by a transferor trust to a transferee trust under s. 107(2), s. 107.4(3), or para. (f) of s. 248(1) 'disposition', (a)(i) subject to paras. (b) to (b.3), the transferee trust's next s. 104(4)-(5.2) disposition day (ignoring paras. (4)(a.2) and (a.3)) is deemed to be the earliest of (A) the transferor's next s. 104(4) day, (B) the transferee's own next s. 104(4) day, (C)/(C.1) the transfer day if a spousal/alter-ego/joint-spousal/self-benefit trust transfers while the measuring individual is alive, and (D) the transfer day in former s. 104(5.3) deferral cases; (a)(ii) if accelerated, ss. 104(4)-(5.2) do not apply again on the transferee's later original day; (b)-(b.3) exempt matching-category transfers (spousal-to-spousal, alter-ego-to-alter-ego, joint-spousal-to-joint-spousal, and para. (4)(a.4)-to-(4)(a.4) while the measuring individual is alive); and (c) preserves characterization for former s. 104(5.3)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_5_8, and_assoc]

end rule_ITA_104_5_8

namespace rule_ITA_104_6_SPEC

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_SPEC.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_SPEC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a specialized trust (employee trust, EBP trust, non-exempt RRSP/RRIF trust, communal organization trust, or ELHT)" = true ∧
    x.premise "Paragraph (a): employee trust (deducts non-business income)" = true ∧
    x.premise "Paragraph (a.1): trust governed by an employee benefit plan (paid in the year)" = true ∧
    x.premise "Paragraph (a.2): RRSP/RRIF trust subject to Part I tax under para. 146(4)(c) or s. 146.3(3.1) (paid in the year)" = true ∧
    x.premise "Paragraph (a.3): s. 143(1) religious congregation trust (became payable in the year)" = true ∧
    x.premise "Paragraph (a.4): employee life and health trust (became payable as a designated employee benefit)" = true ∧
    x.defeats "104(7)" = false ∧
    x.defeats "104(7.01)" = false ∧
    x.defeats "104(7.02)" = false ∧
    x.defeats "104(7.1)" = false ∧
    x.invoked "Subject to ss. 104(7) to (7.1), for Part I purposes, a specialized trust may deduct in computing its income for a taxation year: (a) employee trust — income before s. 104(6) exceeding net business income (business income minus business loss, floored at nil); (a.1) employee benefit plan trust — part of pre-104(6) income paid in the year to a beneficiary; (a.2) trust taxable under para. 146(4)(c) or s. 146.3(3.1) — part of pre-104(6) income paid in the year to a beneficiary; (a.3) s. 143(1) religious congregation trust — part of income payable in the year to a beneficiary; (a.4) employee life and health trust — amount payable in the year as a s. 144.1(1) designated employee benefit." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_SPEC, and_assoc]

end rule_ITA_104_6_SPEC

namespace rule_ITA_104_6_B

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_B.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust (other than a specialized trust under paras. 104(6)(a)-(a.4))" = true ∧
    x.premise "Trust is not governed by paras. 104(6)(a) to (a.4)" = true ∧
    x.premise "A is income (determined without ss. 104(6) and (12)) payable in the year to a beneficiary or included under s. 105(2)" = true ∧
    x.premise "B is (i) disallowed income payable to beneficiaries other than the measuring individual plus death-year ss. 104(4)-(5.2)/12(10.2) inclusions for para. (4)(a)/(a.4) trusts when para. 104(13.4)(b) does not apply, or (ii) for a SIFT trust, A minus excess(A, non-portfolio earnings) (i.e., lesser of A and non-portfolio earnings)" = true ∧
    x.premise "Claimed amount cannot exceed excess(A, B)" = true ∧
    x.defeats "104(7)" = false ∧
    x.defeats "104(7.01)" = false ∧
    x.defeats "104(7.02)" = false ∧
    x.defeats "104(7.1)" = false ∧
    x.invoked "Subject to ss. 104(7) to (7.1), a trust not governed by paras. 104(6)(a)-(a.4) may deduct in computing its income for a taxation year the amount it claims not exceeding the amount, if any, determined by the formula A – B, where A is the part of its income (before ss. 104(6) and (12)) that became payable in the year to, or was included under s. 105(2) in the income of, a beneficiary, and B is (i) for a live spousal/alter-ego/joint-spousal/para. (4)(a.4) trust, income payable to beneficiaries other than the measuring individual plus death-year deemed disposition and s. 12(10.2) inclusions when para. 104(13.4)(b) does not apply, and (ii) for a SIFT trust, the non-deductible distributions amount A − excess(A, non-portfolio earnings)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_6_B, and_assoc]

end rule_ITA_104_6_B

namespace rule_ITA_104_7

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust not resident in Canada throughout the year" = true ∧
    x.premise "Beneficiary was at any time in the year a designated beneficiary of the trust (as applies for s. 210.3)" = true ∧
    x.premise "Exception: deduction is permitted if the trust was resident in Canada throughout the year" = true ∧
    x.defeats "104(6)(b)" = false ∧
    x.defeats "104(6)(a)" = false ∧
    x.performed "No deduction may be made under s. 104(6) in computing a trust's income for a taxation year in respect of income that became payable in the year to a beneficiary who was at any time in the year a designated beneficiary (for s. 210.3 purposes), unless throughout the year the trust was resident in Canada." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7, and_assoc]

end rule_ITA_104_7

namespace rule_ITA_104_7_01

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is deemed resident in Canada for the taxation year by s. 94(3)" = true ∧
    x.premise "Reduces maximum s. 104(6) deduction by non-resident designated income plus sum of A × B Part XIII adjustments" = true ∧
    x.defeats "104(6)(b)" = false ∧
    x.candidate "Where a trust is deemed resident in Canada for a taxation year under s. 94(3), its maximum s. 104(6) deduction is capped at the amount, if any, by which (a) the maximum otherwise deductible under s. 104(6) exceeds (b) the sum of (i) designated income (s. 210) payable in the year to a non-resident beneficiary and (ii) the total of all Part XIII A × B adjustment amounts (encoded per-item in ITA-104-7.01-TREATY at B = 0.35 and ITA-104-7.01-OTHER at B = 0.6)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01, and_assoc]

end rule_ITA_104_7_01

namespace rule_ITA_104_7_01_TREATY

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_TREATY.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_TREATY x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is an amount (other than subpara. (i) designated income) paid or credited to the trust, otherwise subject to Part XIII tax (ignoring subpara. 94(3)(a)(viii), para. 212(2)(b), ss. 216 and 217), and payable in the year to a non-resident beneficiary" = true ∧
    x.premise "Trust establishes to the satisfaction of the Minister that the non-resident beneficiary resides in a country with a Canadian tax treaty limiting Canadian tax on the amount" = true ∧
    x.candidate "In computing the s. 104(7.01)(b)(ii) reduction for a s. 94(3) deemed-resident trust, each Part XIII amount A paid or credited to the trust and payable in the year to a non-resident beneficiary is multiplied by B = 0.35 where the trust establishes to the Minister's satisfaction that the non-resident beneficiary resides in a tax-treaty country limiting Canadian income tax on that amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_TREATY, and_assoc]

end rule_ITA_104_7_01_TREATY

namespace rule_ITA_104_7_01_OTHER

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_OTHER.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_OTHER x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A is a Part XIII amount described in subpara. 104(7.01)(b)(ii) payable to a non-resident beneficiary" = true ∧
    x.premise "Clause (A) treaty limitation is not established to the satisfaction of the Minister" = true ∧
    x.candidate "In computing the s. 104(7.01)(b)(ii) reduction for a s. 94(3) deemed-resident trust, each Part XIII amount A paid or credited to the trust and payable in the year to a non-resident beneficiary is multiplied by B = 0.6 in any case where the treaty condition in clause (A) is not established." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_01_OTHER, and_assoc]

end rule_ITA_104_7_01_OTHER

namespace rule_ITA_104_7_02

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_02.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_02 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "an estate arising on an individual's death" = true ∧
    x.premise "Trust is an estate arising on and as a consequence of an individual's death" = true ∧
    x.premise "Payment is a gift for which an amount is deducted under s. 118.1 for any taxation year in computing the individual's Part I tax" = true ∧
    x.defeats "104(6)(b)" = false ∧
    x.performed "No deduction may be made under s. 104(6) in computing the income of an estate that arose on and as a consequence of an individual's death in respect of a payment to the extent that the payment is a gift for which an amount is deducted under s. 118.1 for any taxation year in computing the individual's Part I tax payable. (Bilingual divergence: EN narrows the bar to 'an estate that arose on and as a consequence of an individual's death', whereas FR says 'une fiducie ... établie le jour du décès ... et par suite de ce décès', which is broader on its face; under R. v. Daoust the narrower EN class — the estate — is the shared meaning.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_02, and_assoc]

end rule_ITA_104_7_02

namespace rule_ITA_104_7_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a non-personal trust with mismatched capital and income percentages" = true ∧
    x.premise "Trust is not a personal trust" = true ∧
    x.premise "Reasonable to consider one of the main purposes of any term, condition, right or other attribute of an interest is to give a beneficiary a percentage interest in property > percentage interest in income" = true ∧
    x.defeats "104(6)(b)" = false ∧
    x.performed "Where it is reasonable to consider that one of the main purposes of any term, condition, right or attribute of an interest in a trust (other than a personal trust) is to give a beneficiary a percentage interest in trust property greater than the beneficiary's percentage interest in trust income, no amount may be deducted under para. 104(6)(b) in computing the trust's income." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_1, and_assoc]

end rule_ITA_104_7_1

namespace rule_ITA_104_7_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer avoiding s. 104(7.1)" = true ∧
    x.premise "Taxpayer acquired a right to or to acquire an interest in a trust, or a right to or to acquire a property of a trust" = true ∧
    x.premise "It is reasonable to consider that one of the main purposes of the acquisition was to avoid the application of s. 104(7.1) in respect of the trust" = true ∧
    x.premise "Disposition of the right (other than pursuant to exercising the right), the interest, or the property" = true ∧
    x.performed "Notwithstanding any other provision of the Act, where (a) a taxpayer acquired a right to or to acquire a trust interest or trust property and (b) one of the main purposes of the acquisition was to avoid s. 104(7.1), then on a disposition of the right (other than pursuant to its exercise), the interest, or the property, there shall be included in computing income for the year of disposition the excess, if any, of proceeds of disposition over cost amount." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_7_2, and_assoc]

end rule_ITA_104_7_2

namespace rule_ITA_104_12

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_12.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust with a preferred beneficiary election" = true ∧
    x.premise "Amounts designated under joint preferred-beneficiary elections under s. 104(14)" = true ∧
    x.invoked "A trust may deduct in computing its income for a taxation year the lesser of (a) the total of all amounts designated under s. 104(14) by the trust in respect of the year and (b) the accumulating income of the trust for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_12, and_assoc]

end rule_ITA_104_12

namespace rule_ITA_104_13

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary under a trust" = true ∧
    x.premise "Paragraph (a): trust not referred to in para. (a) of s. 108(1) 'trust'; amount became payable in the trust's taxation year ending in the beneficiary's year" = true ∧
    x.premise "Paragraph (b): trust governed by an employee benefit plan to which the beneficiary contributed as an employer; amount was paid in the trust's year to the beneficiary" = true ∧
    x.premise "Subject to designations under ss. 104(13.1) and (13.2) and SIFT deemed dividend exclusion under s. 104(16)(c)" = true ∧
    x.performed "A beneficiary under a trust shall include in computing income for a particular taxation year: (a) for a trust other than a para. (a) s. 108(1) excluded trust, the portion of the trust's pre-104(6)/(12) income for its taxation year ending in the beneficiary's year that became payable in the trust's year to the beneficiary; and (b) for an employee benefit plan trust to which the beneficiary contributed as an employer, the portion of pre-104(6)/(12) income paid in the trust's year to the beneficiary." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13, and_assoc]

end rule_ITA_104_13

namespace rule_ITA_104_13_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident non-exempt trust" = true ∧
    x.premise "Trust resident in Canada and not exempt under s. 149(1) throughout the taxation year" = true ∧
    x.premise "Designation made in the trust's Part I return for the year" = true ∧
    x.premise "Designated amount <= A/B × (C - D - E)" = true ∧
    x.premise "Subject to s. 104(13.3): invalid if the trust's taxable income (determined without s. 104(13.3)) is > nil" = true ∧
    x.invoked "Where a trust resident in Canada and not Part I exempt under s. 149(1) throughout a taxation year designates in its return an amount in respect of a beneficiary not exceeding A/B × (C - D - E) (where A is the beneficiary's trust-law income share, B is total beneficiaries' trust-law income shares, C is total income otherwise included for beneficiaries under ss. 104(13) or 105(2) ignoring ss. (13.1)/(13.2), D is the trust's s. 104(6) deduction, and E is C used in s. 104(13.2) or nil), the designated amount is deemed for ss. 104(13) and 105(2) not to have been paid or become payable to or for the beneficiary or out of trust income. (Formula stays in prose because Expr lacks variable-denominator division A/B.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_1, and_assoc]

end rule_ITA_104_13_1

namespace rule_ITA_104_13_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident non-exempt trust" = true ∧
    x.premise "Trust resident in Canada and not exempt under s. 149(1) throughout the taxation year" = true ∧
    x.premise "Designation made in the trust's Part I return for the year" = true ∧
    x.premise "Designated amount <= A/B × C, with C <= excess(total ss. 104(13)/105(2) inclusions, s. 104(6) deduction)" = true ∧
    x.premise "Subject to s. 104(13.3): invalid if the trust's taxable income (determined without s. 104(13.3)) is > nil" = true ∧
    x.defeats "104(21)" = false ∧
    x.invoked "Where a trust resident in Canada and not exempt under s. 149(1) throughout a taxation year designates in its return an amount in respect of a beneficiary not exceeding A/B × C (where A is the beneficiary's s. 104(21) capital gains designation, B is total s. 104(21) designations, and C is chosen by the trust up to total beneficiary inclusions under ss. 104(13)/105(2) minus the trust's s. 104(6) deduction), the designated amount (a) is deemed not paid or payable for ss. 104(13) and 105(2) (except applying s. 104(13) for s. 104(21)), and (b) reduces the beneficiary's s. 104(21) taxable capital gains (except for s. 104(21) as applied to ss. 104(21.1)/(21.2)). (Formula stays in prose because Expr lacks variable-denominator division A/B.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_2, and_assoc]

end rule_ITA_104_13_2

namespace rule_ITA_104_13_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust's taxable income for the year (determined without s. 104(13.3)) > nil" = true ∧
    x.defeats "104(13.1)" = false ∧
    x.defeats "104(13.2)" = false ∧
    x.candidate "Any designation made under s. 104(13.1) or s. 104(13.2) by a trust in its Part I return for a taxation year is invalid if the trust's taxable income for the year, determined without reference to s. 104(13.3), is greater than nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_3, and_assoc]

end rule_ITA_104_13_3

namespace rule_ITA_104_13_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Individual's death is the death or later death referred to in para. 104(4)(a), (a.1) or (a.4)" = true ∧
    x.premise "Paragraph (b.1) gate for para. (b): (i) individual resident in Canada immediately before death, (ii) trust is a testamentary post-1971 spousal/CLP trust created by will of a taxpayer who died before 2017, and (iii) joint election filed by trust and legal representative of individual's graduated rate estate with both returns" = true ∧
    x.defeats "104(13.4)" = false ∧
    x.candidate "Where an individual's death on a day in a trust's taxation year is the measuring death under para. 104(4)(a), (a.1) or (a.4), (a) the trust's taxation year is deemed to end at day-end, a new taxation year begins immediately after, and the trust is deemed not to have established a prior fiscal period; (b) subject to para. (b.1), notwithstanding s. 104(24), the trust's pre-104(6)/(12) income for that year is deemed payable to the deceased individual (and not to another beneficiary or under s. 105(2)); (b.1) para. (b) applies ONLY if the individual was resident in Canada immediately before death, the trust was a post-1971 testamentary spousal/CLP trust created by will of a taxpayer who died before 2017, and the trust and the legal representative of the individual's graduated rate estate jointly elect in prescribed form with both returns; and (c) filing and balance-due dates under para. 150(1)(c), s. 248(1) and Reg. 204(2) track the calendar year end." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_13_4, and_assoc]

end rule_ITA_104_13_4

namespace rule_ITA_104_14

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_14.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_14 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust and a preferred beneficiary under the trust" = true ∧
    x.premise "Trust and a preferred beneficiary jointly elect in prescribed manner" = true ∧
    x.premise "Designated portion of accumulating income does not exceed the beneficiary's s. 104(15) allocable amount" = true ∧
    x.invoked "Where a trust and a preferred beneficiary jointly elect in prescribed manner for a taxation year of the trust, the designated portion of the trust's accumulating income — not exceeding the preferred beneficiary's allocable amount under s. 104(15) — shall be included in the preferred beneficiary's income for the beneficiary's taxation year in which the trust's year ended and shall not be included in any beneficiary's income for a subsequent taxation year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_14, and_assoc]

end rule_ITA_104_14

namespace rule_ITA_104_15

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_15.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_15 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): spousal/alter-ego/joint-spousal trust with measuring beneficiary alive at year-end -> full accumulating income for that beneficiary, nil for others" = true ∧
    x.premise "Paragraph (b): other trusts where preferred beneficiary's interest is not solely contingent on death of a capital-only beneficiary -> full accumulating income" = true ∧
    x.premise "Paragraph (c): any other case -> nil" = true ∧
    x.candidate "For s. 104(14), a preferred beneficiary's allocable amount for a taxation year is: (a) for an alter ego, joint spousal/CLP, post-1971 spousal/CLP, or pre-1972 spousal trust while a measuring beneficiary is alive at year-end — the trust's accumulating income if the preferred beneficiary is that measuring beneficiary, otherwise nil; (b) otherwise, if the preferred beneficiary's interest is not solely contingent on the death of another beneficiary who has a capital interest and no income interest — the trust's accumulating income; and (c) in any other case, nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_15, and_assoc]

end rule_ITA_104_15

namespace rule_ITA_104_16

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_16.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_16 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Non-deductible distributions amount C is determined under subpara. (ii) of B in para. 104(6)(b) for a SIFT trust" = true ∧
    x.premise "An amount became payable by the SIFT trust to a beneficiary in the taxation year" = true ∧
    x.defeats "104(13)" = false ∧
    x.candidate "If a SIFT trust has a non-deductible distributions amount under subpara. (ii) of B in para. 104(6)(b) for a taxation year, (a) each beneficiary to whom an amount became payable is deemed to have received a taxable dividend from a taxable Canadian corporation at that time, (b) in the amount A/B × C (where A is the amount payable to the beneficiary at that time, B is total amounts payable to all beneficiaries in the year, and C is the non-deductible distributions amount), (c) that dividend amount is deemed not an amount payable to the beneficiary for s. 104(13), and (d) for Part XIII the SIFT trust is deemed a Canadian-resident corporation paying the dividend. (Formula stays in prose because Expr lacks variable-denominator division A/B.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_16, and_assoc]

end rule_ITA_104_16

namespace rule_ITA_104_18

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_18.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_18 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust resident in Canada throughout the taxation year" = true ∧
    x.premise "Income has not become payable in the year" = true ∧
    x.premise "Held in trust for an individual under age 21 before year-end" = true ∧
    x.premise "Right vested at or before year-end otherwise than through a discretionary power" = true ∧
    x.premise "No future condition other than surviving to an age <= 40 years" = true ∧
    x.candidate "Notwithstanding s. 104(24), where part of the pre-104(6)/(12) income of a trust resident in Canada throughout the taxation year (a) has not become payable in the year, (b) was held in trust for an individual who did not attain age 21 before year-end, (c) the right to which vested at or before year-end otherwise than by exercise or non-exercise of any discretionary power, and (d) is not subject to any future condition other than surviving to an age not exceeding 40 years, that part is deemed for ss. 104(6) and 104(13) to have become payable to the individual in the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_18, and_assoc]

end rule_ITA_104_18

namespace rule_ITA_104_19

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_19.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_19 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident trust designating taxable dividends" = true ∧
    x.premise "Trust resident in Canada throughout the particular taxation year" = true ∧
    x.premise "Taxpayer is a beneficiary in the particular taxation year" = true ∧
    x.premise "Amount designated in trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105" = true ∧
    x.premise "Total designations under s. 104(19) <= total taxable dividends received by the trust on shares of taxable Canadian corporations in the year" = true ∧
    x.invoked "A portion of a taxable dividend received by a trust resident in Canada throughout the taxation year on a share of a taxable Canadian corporation is deemed (for the Act other than Part XIII) to be a taxable dividend received by a beneficiary in the beneficiary's year in which the trust's year ends — and deemed not received by the trust for para. 82(1)(b), paras. 107(1)(c)-(d) and s. 112 — if (a) designated in the trust's return and reasonably considered part of the beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105, (b) the taxpayer is a beneficiary in the trust's year, (c) the trust is resident in Canada throughout the year, and (d) total s. 104(19) designations do not exceed total taxable dividends received by the trust from taxable Canadian corporations in the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_19, and_assoc]

end rule_ITA_104_19

namespace rule_ITA_104_20

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_20.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_20 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident trust receiving non-taxable dividends" = true ∧
    x.premise "Dividend (other than a taxable dividend) paid on a share of a corporation resident in Canada" = true ∧
    x.premise "Trust resident in Canada throughout the taxation year" = true ∧
    x.premise "Reasonably considered part of an amount that became payable in the year to the particular beneficiary" = true ∧
    x.performed "The portion of total non-taxable dividends (e.g., capital dividends) paid on shares of a Canadian-resident corporation to a trust resident in Canada throughout the taxation year that can reasonably be considered part of an amount that became payable in the year to a particular beneficiary shall be designated by the trust in its return for the year for subclause 53(2)(h)(i.1)(B)(II), paras. 107(1)(c)-(d), and ss. 112(3.1), (3.2), (3.31) and (4.2)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_20, and_assoc]

end rule_ITA_104_20

namespace rule_ITA_104_21

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident trust designating net taxable capital gains" = true ∧
    x.premise "Trust resident in Canada throughout the particular taxation year" = true ∧
    x.premise "Taxpayer is a beneficiary and resident in Canada (unless trust is a mutual fund trust throughout the year)" = true ∧
    x.premise "Designated in the trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105" = true ∧
    x.premise "Total s. 104(21) designations <= trust's net taxable capital gains (s. 104(21.3))" = true ∧
    x.defeats "132(5.1)(b)" = false ∧
    x.invoked "For ss. 3 and 111 (except as they apply for s. 110.6) and subject to para. 132(5.1)(b), an amount in respect of a trust's net taxable capital gains (s. 104(21.3)) is deemed a taxable capital gain of a beneficiary from disposing of capital property if (a) designated in the trust's return and reasonably considered part of the beneficiary's income under para. 104(13)(a), s. 104(14) or s. 105, (b) the taxpayer is a beneficiary resident in Canada (unless the trust is a mutual fund trust throughout the year), (c) the trust is resident in Canada throughout the year, and (d) total s. 104(21) designations do not exceed the trust's net taxable capital gains for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21, and_assoc]

end rule_ITA_104_21

namespace rule_ITA_104_21_01

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_01.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust for its taxation year including February 22, 1994" = true ∧
    x.premise "Trust filed its return for the taxation year including February 22, 1994" = true ∧
    x.premise "Made solely because of a net taxable capital gains change from a s. 110.6(25), (26) or (27) election or revocation" = true ∧
    x.premise "Filed with the Minister with an amended return when the s. 110.6 election or revocation is filed" = true ∧
    x.invoked "A trust that filed its return for its taxation year including February 22, 1994 may subsequently designate, amend, or revoke a s. 104(21) designation where (a) done solely because of a change in net taxable capital gains resulting from a s. 110.6(25), (26) or (27) election or revocation and (b) filed with an amended return when that election or revocation is filed." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_01, and_assoc]

end rule_ITA_104_21_01

namespace rule_ITA_104_21_02

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_02.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_02 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Section 104(21.01) action affects a beneficiary's s. 104(21.2) amount" = true ∧
    x.premise "Trust makes a matching s. 104(21.2) designation, amendment or revocation and files it under para. 104(21.01)(b)" = true ∧
    x.defeats "104(21.01)" = false ∧
    x.candidate "A designation, amendment or revocation under s. 104(21.01) that affects a beneficiary's s. 104(21.2) amount may be made only where the trust makes and files a corresponding s. 104(21.2) designation, amendment or revocation with the Minister at the same time required by para. 104(21.01)(b)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_02, and_assoc]

end rule_ITA_104_21_02

namespace rule_ITA_104_21_03

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_03.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_03 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Action taken under s. 104(21) or (21.2) in accordance with s. 104(21.01)" = true ∧
    x.candidate "Where a trust designates, amends or revokes under s. 104(21) or (21.2) in accordance with s. 104(21.01), (a) the designation or amended designation is deemed made in the trust's return for its taxation year including February 22, 1994, and (b) a revoked designation is deemed (except for ss. 104(21.01)-(21.03)) never to have been made." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_03, and_assoc]

end rule_ITA_104_21_03

namespace rule_ITA_104_21_2_A

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_A.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a personal trust or s. 7(2) trust designating under s. 104(21)" = true ∧
    x.premise "Trust is a personal trust or a s. 7(2) trust" = true ∧
    x.premise "Trust designates an amount in respect of a beneficiary under s. 104(21)" = true ∧
    x.performed "Where a personal trust or a s. 7(2) trust designates an amount under s. 104(21) in respect of a beneficiary for a designation year, the trust shall designate in its Part I return for the designation year an amount in respect of its eligible taxable capital gains equal to the beneficiary's amounts determined under subparas. 104(21.2)(b)(i) and (ii)." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_A, and_assoc]

end rule_ITA_104_21_2_A

namespace rule_ITA_104_21_2_B

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_B.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Personal trust or s. 7(2) trust designates under s. 104(21)" = true ∧
    x.premise "Subparagraph (b)(i) deemed disposition applies if a taxable capital gain is determined for the beneficiary under clause (ii)(A), (B) or (C)" = true ∧
    x.premise "QFFP gain = (A × B × C)/(D × E); QSBC gain = (A × B × F)/(D × E)" = true ∧
    x.premise "G - H is floored at zero by ITA s. 257" = true ∧
    x.premise "Capital properties deemed disposed of by the beneficiary in that taxation year for s. 110.6" = true ∧
    x.candidate "Where a personal trust or s. 7(2) trust designates under s. 104(21), for s. 120.4 and for ss. 3, 74.3 and 111 as they apply for s. 110.6, the beneficiary is deemed (i) to have disposed of QFFP or QSBC capital property in the beneficiary's taxation year in which the designation year ends, and (ii) to have a taxable capital gain from QFFP equal to (A × B × C)/(D × E) and from QSBC shares equal to (A × B × F)/(D × E), where A = lesser(G - H, eligible taxable capital gains) with G = total s. 104(21) designations and H = total s. 104(13.2) designations (floored at zero by s. 257), B = excess(beneficiary's 104(21) designation, beneficiary's 104(13.2) designation), C = trust's para. 3(b) QFFP net gain, F = trust's para. 3(b) QSBC net gain (non-QFFP), D = sum of B over all beneficiaries, and E = C + F. (The outer ratio formulas stay in prose because Expr lacks variable-denominator division; the typed formula encodes the statutory pool cap A = lesser(excess(G, H), eligibleTaxableCapitalGains).)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_2_B, and_assoc]

end rule_ITA_104_21_2_B

namespace rule_ITA_104_21_21

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_21.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_21 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Clause 104(21.2)(b)(ii)(A) deems a QFFP taxable capital gain" = true ∧
    x.premise "Beneficiary's taxation year and trust's designation year end on or after June 25, 2024 and before 2025" = true ∧
    x.premise "Trust complies with s. 104(21.22)" = true ∧
    x.candidate "For 2024 LCGE transition (s. 110.6(2.2)): if clause 104(21.2)(b)(ii)(A) deems a beneficiary to have a QFFP taxable capital gain for a beneficiary's taxation year ending on or after June 25, 2024 and before 2025, and the trust complies with s. 104(21.22), the beneficiary is deemed to have a post-June 24, 2024 QFFP taxable capital gain equal to A × B/C (where A is the QFFP taxable capital gain, B is the trust's para. 3(b) QFFP net gain on dispositions on or after June 25, 2024 and before 2025, and C is total trust para. 3(b) QFFP net gain for the designation year). (Formula stays in prose because Expr lacks variable-denominator division B/C. Bilingual note: FR element A reads 'le montant de gain en capital (BAPA)' omitting 'imposable', although the French defined term in the subsection is 'gain en capital imposable (BAPA)'; shared meaning is the taxable capital gain.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_21, and_assoc]

end rule_ITA_104_21_21

namespace rule_ITA_104_21_22

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_22 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust for a 2024 designation year" = true ∧
    x.performed "A trust shall determine and designate, in its Part I return for a designation year, the amount determined under s. 104(21.21) as the beneficiary's taxable capital gain from post-June 24, 2024 (and pre-2025) QFFP dispositions." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_22, and_assoc]

end rule_ITA_104_21_22

namespace rule_ITA_104_21_23

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_23.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_23 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Clause 104(21.2)(b)(ii)(B) deems a QSBC taxable capital gain" = true ∧
    x.premise "Beneficiary's taxation year and trust's designation year end on or after June 25, 2024 and before 2025" = true ∧
    x.premise "Trust complies with s. 104(21.24)" = true ∧
    x.premise "Excludes amounts already included in computing the s. 104(21.21) QFFP designation" = true ∧
    x.candidate "For 2024 LCGE transition (s. 110.6(2.2)): if clause 104(21.2)(b)(ii)(B) deems a beneficiary to have a QSBC taxable capital gain for a beneficiary's taxation year ending on or after June 25, 2024 and before 2025, and the trust complies with s. 104(21.24), the beneficiary is deemed to have a post-June 24, 2024 (and pre-2025) QSBC taxable capital gain equal to A × B/C (excluding amounts already designated under s. 104(21.21)). (Formula stays in prose because Expr lacks variable-denominator division B/C. Bilingual note: FR element C specifies 'de la fiducie' where EN element C omits 'of the trust', without changing the substantive result.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_23, and_assoc]

end rule_ITA_104_21_23

namespace rule_ITA_104_21_24

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_24 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust for a 2024 designation year" = true ∧
    x.performed "A trust shall determine and designate, in its Part I return for a designation year, the amount determined under s. 104(21.23) as the beneficiary's taxable capital gain from post-June 24, 2024 (and pre-2025) QSBC share dispositions (excluding amounts already included under s. 104(21.21))." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_24, and_assoc]

end rule_ITA_104_21_24

namespace rule_ITA_104_21_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "A: direct taxable capital gains from capital property held by the trust immediately before disposition" = true ∧
    x.premise "B: taxable capital gains flowed into the trust under s. 104(21)" = true ∧
    x.premise "C: allowable capital losses (excluding allowable business investment losses)" = true ∧
    x.premise "D: net capital loss deducted under para. 111(1)(b) for the year" = true ∧
    x.candidate "For the purposes of s. 104, the 'net taxable capital gains' of a trust for a taxation year is the amount, if any, determined by the formula A + B – C – D, where A is total taxable capital gains from dispositions of capital property held immediately before disposition, B is total amounts deemed by s. 104(21) to be taxable capital gains of the trust, C is total allowable capital losses (other than ABILs) of the trust for the year, and D is the net capital loss deduction under para. 111(1)(b) for the year." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_21_3, and_assoc]

end rule_ITA_104_21_3

namespace rule_ITA_104_22

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident trust designating foreign source income" = true ∧
    x.premise "Trust resident in Canada throughout the particular taxation year" = true ∧
    x.premise "Taxpayer is a beneficiary in the particular taxation year" = true ∧
    x.premise "Designated in trust's Part I return and reasonably considered part of beneficiary's income under para. 104(13)(a) or s. 104(14)" = true ∧
    x.premise "Total designations for the source <= trust's income from that source" = true ∧
    x.invoked "For ss. 104(22), 104(22.1) and s. 126, an amount in respect of a trust's foreign-source income is deemed to be foreign-source income of a beneficiary for the beneficiary's taxation year in which the trust's year ends if (a) designated in the trust's Part I return and reasonably considered part of the beneficiary's income under para. 104(13)(a) or s. 104(14), (b) the taxpayer is a beneficiary in the trust's year, (c) the trust is resident in Canada throughout the year, and (d) total s. 104(22) designations for that source do not exceed the trust's income from that source." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22, and_assoc]

end rule_ITA_104_22

namespace rule_ITA_104_22_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer is a beneficiary under a trust with a s. 104(22) designation for a foreign source" = true ∧
    x.candidate "For s. 104(22.1) and s. 126, a beneficiary under a trust is deemed to have paid as business-income tax or non-business-income tax for a taxation year in respect of a foreign source the amount A × B/C, where A is the foreign business-income or non-business-income tax paid by the trust for the source (before s. 104(22.3)), B is the beneficiary's s. 104(22) designated foreign-source income, and C is the trust's income from that source. (Formula stays in prose because Expr lacks variable-denominator division B/C.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_1, and_assoc]

end rule_ITA_104_22_1

namespace rule_ITA_104_22_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust making s. 104(22) foreign-income designations" = true ∧
    x.performed "For s. 126, there shall be deducted in computing a trust's income from a foreign source for a taxation year the total of all amounts deemed by s. 104(22) designations for the year to be foreign-source income of beneficiaries." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_2, and_assoc]

end rule_ITA_104_22_2

namespace rule_ITA_104_22_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust making s. 104(22) foreign-income designations" = true ∧
    x.performed "For s. 126, there shall be deducted in computing the business-income tax or non-business-income tax paid by a trust for a taxation year in respect of a source the total of all amounts deemed (because of s. 104(22) designations, via s. 104(22.1)) to be paid by beneficiaries in respect of that source." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_3, and_assoc]

end rule_ITA_104_22_3

namespace rule_ITA_104_22_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of ss. 104(22) to 104(22.3), 'business-income tax' and 'non-business-income tax' have the meanings assigned by subsection 126(7)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_22_4, and_assoc]

end rule_ITA_104_22_4

namespace rule_ITA_104_23

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_23.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_23 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is a graduated rate estate" = true ∧
    x.premise "Paragraph (d): individual beneficiary died after end of a trust taxation year and before end of the calendar year in which that trust year ended" = true ∧
    x.premise "Legal representative may elect to file a separate return for the stub period" = true ∧
    x.defeats "114.2" = false ∧
    x.defeats "118.93" = false ∧
    x.candidate "For a graduated rate estate, (c) a person's income for a taxation year from the trust is deemed to be the person's benefits from or under the trust for the trust's taxation year(s) ending in the year under ss. 104 and 105, and (d) where an individual having income from the trust died after the end of a trust taxation year and before calendar year-end, stub-period income from trust year-end to death is included in the deceased's terminal return unless the legal representative elects to file a separate return for the stub period and pay tax as if the individual were another person whose only income were that stub-period trust income (with personal credits under ss. 110, 118-118.7 and 118.9, subject to ss. 114.2 and 118.93)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_23, and_assoc]

end rule_ITA_104_23

namespace rule_ITA_104_24

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_24.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_24 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paid in the year to the beneficiary, OR beneficiary was entitled in the year to enforce payment of it" = true ∧
    x.candidate "For ss. 104(6), (7), (7.01), (13), (16) and (20), subpara. 53(2)(h)(i.1) and ss. 94(5.2) and (8), an amount is deemed not to have become payable to a beneficiary in a taxation year unless it was paid in the year to the beneficiary or the beneficiary was entitled in the year to enforce payment of it." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_24, and_assoc]

end rule_ITA_104_24

namespace rule_ITA_104_27

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is resident in Canada and is the graduated rate estate of the individual in the taxation year" = true ∧
    x.premise "Receives a superannuation or pension benefit or a benefit out of or under a foreign retirement arrangement" = true ∧
    x.premise "Designated in trust's Part I return, reasonably part of beneficiary's s. 104(13) income, and not designated to another beneficiary" = true ∧
    x.premise "Paragraph (c): spouse/CLP pension income credit (ss. 118(3)/(7))" = true ∧
    x.premise "Paragraph (d): spouse/CLP RPP death single amount (excl. actuarial surplus) or para. 60(j) transfer" = true ∧
    x.premise "Paragraph (e): infirm dependent child/grandchild (cl. 60(l)(v)(B.01)) or child/grandchild under age 18 at death (subcl. 60(l)(v)(B.1)(II))" = true ∧
    x.candidate "Where a trust resident in Canada that is an individual's graduated rate estate receives a superannuation/pension benefit or foreign retirement arrangement benefit and designates a beneficiary's share in its return (part of the beneficiary's s. 104(13) income, not designated to any other beneficiary): (c) if the benefit is subpara. (a)(i) s. 118(7) pension income and the beneficiary is the individual's spouse or common-law partner, it is deemed qualifying pension income for ss. 118(3) and (7); (d) if a single RPP death lump sum (excluding actuarial surplus) for a spouse/CLP or a para. 60(j)-eligible amount, it is an eligible amount for para. 60(j); and (e) if a single RPP death lump sum (excluding actuarial surplus) for a child or grandchild who was (i) financially dependent due to mental/physical infirmity (cl. 60(l)(v)(B.01)) or (ii) under age 18 at death (subcl. 60(l)(v)(B.1)(II)), it is deemed a para. 60(l) RPP rollover payment. (Bilingual notes: French folds EN (a)-(b) into the chapeau so EN (c)-(e) correspond to FR (a)-(c); in subpara. (d)(ii) [FR (b)(ii)], EN is counterfactual 'would be ... if the benefit had been received by the beneficiary' whereas FR phrases it as a condition 'à la condition que le bénéficiaire ait reçu celle-ci au même moment que la fiducie' — shared meaning is the EN hypothetical.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27, and_assoc]

end rule_ITA_104_27

namespace rule_ITA_104_27_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is resident in Canada and is the graduated rate estate of the individual in the trust year" = true ∧
    x.premise "Receives a DPSP amount as a consequence of the individual's death, not part of a series of periodic payments" = true ∧
    x.premise "Individual was an employee of a participating employer" = true ∧
    x.premise "Portion is included in trust income under s. 147(10), reasonably part of surviving spouse/CLP's s. 104(13) income, and designated in trust's Part I return" = true ∧
    x.candidate "Where a trust resident in Canada that is an individual's graduated rate estate receives a non-periodic lump-sum amount from a deferred profit sharing plan (DPSP) as a consequence of the death of an employee-participant, the portion included in trust income under s. 147(10), reasonably part of the surviving spouse or common-law partner's s. 104(13) income, and designated in the trust's return is an eligible amount for the spouse/CLP under para. 60(j)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_27_1, and_assoc]

end rule_ITA_104_27_1

namespace rule_ITA_104_28

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_28.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_28 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Graduated rate estate receives an amount on or after the individual's death in recognition of service in an office or employment" = true ∧
    x.premise "Portion reasonably considered paid or payable to a beneficiary under the estate" = true ∧
    x.candidate "If an individual's graduated rate estate receives a death benefit amount on or after the individual's death in recognition of service in an office or employment, the portion reasonably considered paid or payable to a beneficiary under the estate is deemed (a) received by the beneficiary at that time in recognition of the individual's service, and (b) except for s. 104(28), not received by the estate." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_28, and_assoc]

end rule_ITA_104_28

namespace rule_ITA_104_30

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_30 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust paying Part XII.2 tax" = true ∧
    x.performed "For Part I purposes, there shall be deducted in computing the income of a trust for a taxation year the tax paid by the trust for the year under Part XII.2." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_30, and_assoc]

end rule_ITA_104_30

namespace rule_ITA_104_31

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_31.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_31 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Amount deemed paid by beneficiary under s. 210.2(3) for the trust's taxation year" = true ∧
    x.candidate "The amount in respect of a trust's taxation year deemed under s. 210.2(3) to have been paid by a beneficiary on account of Part I tax (refundable Part XII.2 tax credit) is deemed, for s. 104(13), to be an amount in respect of trust income for the year that became payable by the trust to the beneficiary at year-end." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_104_31, and_assoc]

end rule_ITA_104_31

namespace rule_ITA_105_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer receiving benefits from or under a trust" = true ∧
    x.premise "Benefit to taxpayer during a taxation year from or under a trust, irrespective of when created" = true ∧
    x.premise "Carve-out (a): value otherwise required to be included in income for a taxation year" = true ∧
    x.premise "Carve-out (b): value deducted (or that would be deducted without clause 53(2)(h)(i.1)(B)) under para. 53(2)(h) in computing ACB" = true ∧
    x.defeats "105(2)" = false ∧
    x.performed "Subject to s. 105(2), the value of all benefits to a taxpayer during a taxation year from or under a trust (irrespective of when created) shall be included in computing the taxpayer's income for the year, except to the extent that the value (a) is otherwise required to be included in computing the taxpayer's income for a taxation year, or (b) has been deducted under para. 53(2)(h) in computing the ACB of the taxpayer's trust interest (or would be so deducted if para. 53(2)(h) applied and were read without clause 53(2)(h)(i.1)(B))." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_1, and_assoc]

end rule_ITA_105_1

namespace rule_ITA_105_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a tenant for life or other beneficiary" = true ∧
    x.premise "Paid by a trust out of income of the trust for upkeep, maintenance or taxes of or in respect of property" = true ∧
    x.premise "Property is required under the terms of the trust arrangement to be maintained for the use of a tenant for life or a beneficiary" = true ∧
    x.premise "Extent limit: such part as is reasonable in the circumstances" = true ∧
    x.performed "Such part of an amount paid by a trust out of income of the trust for the upkeep, maintenance or taxes of or in respect of property that, under the terms of the trust arrangement, is required to be maintained for the use of a tenant for life or a beneficiary as is reasonable in the circumstances shall be included in computing the income of the tenant for life or other beneficiary from the trust for the taxation year for which it was paid." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_105_2, and_assoc]

end rule_ITA_105_2

namespace rule_ITA_106_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer with income from an income interest in a trust" = true ∧
    x.premise "Amount in respect of taxpayer's income interest included in income under s. 106(2) or s. 104(13)" = true ∧
    x.premise "Excludes amounts deducted in computing taxable income under s. 112(1) or s. 138(6)" = true ∧
    x.premise "Reduced by amounts that were deductible (FR 'qui étaient déductibles') under s. 106(1) for previous taxation years" = true ∧
    x.invoked "Where an amount in respect of a taxpayer's income interest in a trust has been included in computing income for a taxation year by reason of s. 106(2) or s. 104(13) (except to the extent deducted in computing taxable income under s. 112(1) or s. 138(6)), the taxpayer may deduct in computing income for the year the lesser of (a) the amount so included and (b) the excess, if any, of the cost of the income interest over all amounts in respect of the interest that were deductible under s. 106(1) for previous taxation years (whether or not actually claimed). (Bilingual divergence: EN measures 'the cost to the taxpayer of the income interest' whereas FR says 'prix que le contribuable a payé en contrepartie' — narrower on its face.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1, and_assoc]

end rule_ITA_106_1

namespace rule_ITA_106_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Default deemed cost is nil" = true ∧
    x.premise "Carve-out (a): acquired from the immediate prior beneficiary" = true ∧
    x.premise "Carve-out (b): non-nil cost under para. 128.1(1)(c) or (4)(c) immigration/emigration rules" = true ∧
    x.candidate "The cost to a taxpayer of an income interest in a trust is deemed to be nil unless (a) any part of the interest was acquired from a person who was the beneficiary in respect of the interest immediately before that acquisition, or (b) the cost of any part would otherwise be determined not to be nil under para. 128.1(1)(c) or (4)(c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_1_1, and_assoc]

end rule_ITA_106_1_1

namespace rule_ITA_106_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a taxpayer disposing of an income interest in a trust" = true ∧
    x.premise "Taxpayer disposes of an income interest in a trust in a taxation year" = true ∧
    x.premise "Paragraph (a) does not apply where s. 106(3) applies (trust distribution of property in satisfaction of income interest)" = true ∧
    x.defeats "106(3)" = false ∧
    x.performed "Where in a taxation year a taxpayer disposes of an income interest in a trust, (a) except where s. 106(3) applies, there shall be included in computing income for the year the amount, if any, by which proceeds of disposition exceed any enforceable-payment right amount already included under s. 104(13); (b) any taxable capital gain or allowable capital loss from the disposition is deemed nil; and (c) for greater certainty, the cost of each property received as consideration is its fair market value at disposition." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_2, and_assoc]

end rule_ITA_106_2

namespace rule_ITA_106_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property of a trust distributed by the trust to a beneficiary" = true ∧
    x.premise "Distribution is in satisfaction of all or any part of the taxpayer's income interest in the trust" = true ∧
    x.candidate "For greater certainty, where at any time property of a trust is distributed by the trust to a beneficiary in satisfaction of all or any part of the beneficiary's income interest in the trust, the trust is deemed to have disposed of the property for proceeds of disposition equal to its fair market value at that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_106_3, and_assoc]

end rule_ITA_106_3

namespace rule_ITA_107_1_A

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_A.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is a personal trust or a prescribed trust" = true ∧
    x.premise "Applies only for computing the taxpayer's capital gain, if any, from the disposition (not a capital loss)" = true ∧
    x.premise "Carve-out: does not apply if any part of the interest has ever been acquired for consideration and the trust is non-resident at disposition" = true ∧
    x.candidate "Where a taxpayer disposes of all or part of a capital interest in a personal trust or prescribed trust, for computing the taxpayer's capital gain (if any) from the disposition, the ACB immediately before disposition is — unless any part of the interest was ever acquired for consideration and the trust is non-resident at disposition — deemed to be the greater of (i) ACB otherwise determined and (ii) the excess, if any, of cost amount immediately before disposition over total para. 53(2)(g.1) deductions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_A, and_assoc]

end rule_ITA_107_1_A

namespace rule_ITA_107_1_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxpayer is not a mutual fund trust" = true ∧
    x.premise "Dividends received by trust before disposition (after 1987 if unit trust) and designated under s. 104(19) or (20): (A) for a corporation, s. 104(19) taxable dividends to the extent deductible under s. 112 or s. 115(1) or s. 138(6) in computing taxable income or taxable income earned in Canada for any taxation year, plus s. 104(20) non-taxable dividends; (B) for another trust, s. 104(19) and (20) dividends; (C) for any other non-partnership taxpayer, s. 104(20) dividends" = true ∧
    x.candidate "Where a taxpayer (other than a mutual fund trust) disposes of all or part of a capital interest in a trust, the taxpayer's loss from the disposition is deemed reduced (floored at zero) by the excess of relevant prior corporate dividends designated under s. 104(19) or s. 104(20) (post-1987 if the trust is a unit trust) — namely deductible s. 104(19) and all s. 104(20) for corporations, both s. 104(19) and (20) for trusts, and s. 104(20) for other non-partnership taxpayers — over the portion that previously reduced a loss under para. 107(1)(c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_C, and_assoc]

end rule_ITA_107_1_C

namespace rule_ITA_107_1_D

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_D.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_D x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Disposing taxpayer is a partnership; applies to a partner other than another partnership or a mutual fund trust" = true ∧
    x.premise "Dividends received by trust before disposition (after 1987 if unit trust) and designated to the partnership: (A) for a corporate partner, s. 104(19) taxable dividends to the extent deductible under s. 112 or s. 115(1) or s. 138(6) in computing taxable income or taxable income earned in Canada for any taxation year, plus s. 104(20) dividends received; (B) for a non-trust individual, s. 104(20) dividends received; (C) for another trust, s. 104(19) and (20) dividends received (or that would have been received without s. 104(19))" = true ∧
    x.candidate "Where a partnership disposes of all or part of a capital interest in a trust, the share of a partner (other than another partnership or a mutual fund trust) in the partnership's loss is deemed reduced (floored at zero) by the excess of relevant prior s. 104(19)/(20) dividends flowed through to the partner (deductible s. 104(19) and s. 104(20) for corporations; s. 104(20) for non-trust individuals; both for trusts; post-1987 if unit trust) over the portion that previously reduced a loss under para. 107(1)(d)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_D, and_assoc]

end rule_ITA_107_1_D

namespace rule_ITA_107_1_E

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_E.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_E x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Capital interest is not capital property of the taxpayer (e.g., held on income account)" = true ∧
    x.candidate "If a capital interest in a trust is not capital property of the taxpayer, notwithstanding the s. 108(1) definition 'cost amount', its cost amount is deemed to be the excess, if any, of its cost amount otherwise determined (without para. 107(1)(e) and s. 108(1) 'cost amount') over total prior non-income capital distributions payable before disposition described in subpara. 53(2)(h)(i.1) (read without subclause (B)(I))." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_E, and_assoc]

end rule_ITA_107_1_E

namespace rule_ITA_107_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is a personal trust or a prescribed trust" = true ∧
    x.premise "Paragraph (a): taxpayer made 1994 s. 110.6(19) election on interest and trust did not" = true ∧
    x.premise "Paragraph (b): nil unless acquired from prior beneficiary or non-nil under pre-1993 s. 48, 111(4)(e), or 128.1(1)(c)/(4)(c)" = true ∧
    x.candidate "The cost to a taxpayer of a capital interest in a personal trust or prescribed trust is deemed to be (a) the para. 110.6(19)(a) elected cost where the taxpayer elected under s. 110.6(19) on the interest and the trust did not elect on any trust property, and (b) in any other case, nil, unless (i) any part was acquired from the immediate prior beneficiary or (ii) cost would otherwise be non-nil under pre-1993 s. 48 or para. 111(4)(e) or 128.1(1)(c)/(4)(c)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_1, and_assoc]

end rule_ITA_107_1_1

namespace rule_ITA_107_1_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies for s. 10 inventory valuation of a capital interest in a trust" = true ∧
    x.candidate "For the purpose of s. 10 (inventory valuation), the FMV at any time of a capital interest in a trust is deemed to be the total of (a) its FMV otherwise determined and (b) all prior subpara. 53(2)(h)(i.1) (without subclause (B)(I)) amounts that became payable to the taxpayer before that time." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_2, and_assoc]

end rule_ITA_107_1_2

namespace rule_ITA_107_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property of a personal trust or prescribed trust distributed (not a SIFT trust wind-up event) to a beneficiary" = true ∧
    x.premise "Resulting disposition of all or any part of the beneficiary's capital interest in the trust" = true ∧
    x.premise "Paragraph (d): depreciable property capital cost and deemed prior CCA carryover when trust capital cost > beneficiary deemed cost" = true ∧
    x.defeats "107(2.001)" = false ∧
    x.defeats "107(2.002)" = false ∧
    x.defeats "107(4)" = false ∧
    x.defeats "107(4.1)" = false ∧
    x.defeats "107(4.2)" = false ∧
    x.defeats "107(5)" = false ∧
    x.candidate "Subject to ss. 107(2.001), (2.002) and (4) to (5), where property of a personal trust or prescribed trust is distributed (otherwise than as a SIFT trust wind-up event) to a beneficiary in resulting disposition of all or part of the beneficiary's capital interest, (a) the trust is deemed to dispose of the property at its cost amount immediately before distribution, (b)/(b.1) beneficiary acquires at trust cost amount plus 100% (non-depreciable capital property) or 50% (other property) of any ACB-over-cost-amount excess (encoded in ITA-107-2-B-CAP and ITA-107-2-B-OTH), (c) beneficiary proceeds of disposition of capital interest encoded in ITA-107-2-C, and (d) for depreciable property where trust capital cost exceeds beneficiary's deemed cost, trust capital cost and deemed prior CCA carry over. (Bilingual note: in subpara. (d)(ii), EN says 'deemed to have been allowed' whereas FR says 'réputé avoir été déductible'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2, and_assoc]

end rule_ITA_107_2

namespace rule_ITA_107_2_B_CAP

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_CAP.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_CAP x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 107(2) applies to the distribution" = true ∧
    x.premise "Distributed property is capital property (other than depreciable property), so para. (b.1)(i) specified percentage is 100%" = true ∧
    x.defeats "107(2.2)" = false ∧
    x.candidate "Under a s. 107(2) rollover distribution of non-depreciable capital property (where para. 107(2)(b.1)(i) sets the specified percentage to 100%), subject to s. 107(2.2), the beneficiary is deemed to acquire the property at a cost equal to the trust's cost amount immediately before distribution plus 100% of the excess, if any, of the beneficiary's ACB of the capital interest (without para. 107(1)(a)) over its cost amount to the beneficiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_CAP, and_assoc]

end rule_ITA_107_2_B_CAP

namespace rule_ITA_107_2_B_OTH

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_OTH.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_OTH x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 107(2) applies to the distribution" = true ∧
    x.premise "Distributed property is not non-depreciable capital property, so subpara. (b.1)(iii) specified percentage is 50%" = true ∧
    x.defeats "107(2.2)" = false ∧
    x.candidate "Under a s. 107(2) rollover distribution of property other than non-depreciable capital property (e.g., depreciable property or inventory, where subpara. 107(2)(b.1)(iii) sets the specified percentage to 50%), subject to s. 107(2.2), the beneficiary is deemed to acquire the property at a cost equal to the trust's cost amount immediately before distribution plus 50% of the excess, if any, of the beneficiary's ACB of the capital interest (without para. 107(1)(a)) over its cost amount to the beneficiary." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_B_OTH, and_assoc]

end rule_ITA_107_2_B_OTH

namespace rule_ITA_107_2_C

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_C.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_C x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Subsection 107(2) applies to the distribution" = true ∧
    x.candidate "Under a s. 107(2) rollover distribution, the beneficiary's proceeds of disposition of the capital interest (or part of it) disposed of on the distribution are deemed to be the amount, if any, by which (i) the deemed cost of the distributed property under para. 107(2)(b) computed as if the specified percentage were 100% exceeds (ii) total eligible offsets (assumed debt) of the beneficiary in respect of that interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_C, and_assoc]

end rule_ITA_107_2_C

namespace rule_ITA_107_2_001

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_001.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_001 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a trust electing out of the s. 107(2) rollover" = true ∧
    x.premise "Distribution in full or partial satisfaction of beneficiary's capital interest" = true ∧
    x.premise "Election in prescribed form filed with the trust's return for the distribution year" = true ∧
    x.premise "At least one of (a) trust resident in Canada, (b) taxable Canadian property, or (c) Canadian PE business capital property or inventory" = true ∧
    x.defeats "107(2)" = false ∧
    x.invoked "Where a trust distributes property to a beneficiary in full or partial satisfaction of a capital interest and elects in prescribed form filed with its return for the distribution year, s. 107(2) does not apply if (a) the trust is resident in Canada at distribution, (b) the property is taxable Canadian property, or (c) the property is capital property or inventory used in a business carried on by the trust through a Canadian permanent establishment immediately before distribution." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_001, and_assoc]

end rule_ITA_107_2_001

namespace rule_ITA_107_2_002

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_002.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_002 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary of a non-resident trust electing out of s. 107(2)" = true ∧
    x.premise "Trust is non-resident" = true ∧
    x.premise "Property is not described in para. 107(2.001)(b) or (c)" = true ∧
    x.premise "Beneficiary elects in prescribed form filed with the beneficiary's return for the distribution year" = true ∧
    x.defeats "107(2)" = false ∧
    x.invoked "Where a non-resident trust distributes non-para. 107(2.001)(b)/(c) property in satisfaction of a capital interest and the beneficiary elects in prescribed form filed with the beneficiary's return for the distribution year, (a) s. 107(2) does not apply and (b) for subpara. 107(1)(a)(ii), the beneficiary's cost amount of the interest is deemed nil." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_002, and_assoc]

end rule_ITA_107_2_002

namespace rule_ITA_107_2_01

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_01.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_01 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a personal trust distributing a principal residence under s. 107(2)" = true ∧
    x.premise "Property qualifies as principal residence of a personal trust if designated under para. (c.1) of s. 54" = true ∧
    x.premise "Distributed under s. 107(2)" = true ∧
    x.premise "Trust elects in its return of income for the taxation year" = true ∧
    x.invoked "Where property that would be a principal residence of a personal trust (if designated under para. (c.1) of s. 54 'principal residence') is distributed to a taxpayer under s. 107(2) and the trust elects in its return for that year, (a) the trust is deemed to have disposed of the property immediately before distribution for FMV proceeds and (b) reacquired it at that time at FMV cost (allowing the trust to claim the principal residence exemption before rolling out)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_01, and_assoc]

end rule_ITA_107_2_01

namespace rule_ITA_107_2_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Distribution results in disposition of all or part of beneficiary's capital interest (reading s. 248(1) 'disposition' without paras. (h) and (i))" = true ∧
    x.premise "Subsections 107(2) and (3.1) and sections 88.1 and 132.2 do not apply" = true ∧
    x.premise "Paragraph (c) applies unless trust is a mutual fund trust" = true ∧
    x.premise "Paragraph (d) overrides (a)-(c) for non-resident trust s. 75(2) non-taxable cases" = true ∧
    x.premise "Paragraph (e) applies to pre-2003 mutual fund trust distributions where the trust elected under s. 107(2.11) for the year AND elects in prescribed form in respect of the distribution with its return for the year" = true ∧
    x.candidate "Where trust property is distributed to a beneficiary resulting in disposition of all or part of a capital interest (ignoring paras. (h)-(i) of s. 248(1) 'disposition') and ss. 107(2), 107(3.1), 88.1 and 132.2 do not apply: (a) trust is deemed to dispose of the property at FMV; (b) beneficiary acquires at FMV; (c) unless the trust is a mutual fund trust, beneficiary's proceeds of disposition of the capital interest equal the amount, if any, by which FMV (excluding para. (h)/(i) payments) exceeds the trust's accrued gain on non-resource property (the amount, if any, by which FMV exceeds cost amount plus para. (h)/(i) share) plus eligible offsets; (d) notwithstanding (a)-(c), for a non-resident trust distributing non-107(2.001)(b)/(c) property where s. 75(2) prevents any gain/loss, trust disposes at cost amount, beneficiary acquires at FMV, and beneficiary proceeds equal the amount, if any, by which FMV exceeds para. (h)/(i) payments and eligible offsets; and (e) pre-2003 mutual fund trust election to set beneficiary proceeds equal to FMV." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_1, and_assoc]

end rule_ITA_107_2_1

namespace rule_ITA_107_2_11

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_11.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_11 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-resident trust making s. 107(2.1) distributions" = true ∧
    x.premise "Trust is resident in Canada for the taxation year" = true ∧
    x.premise "Makes one or more distributions to which s. 107(2.1) applies" = true ∧
    x.premise "Elects in prescribed form filed with return for the year or a preceding year to apply para. (a) or para. (b)" = true ∧
    x.premise "Excludes distributions of cash denominated in Canadian dollars" = true ∧
    x.invoked "If a trust resident in Canada makes one or more s. 107(2.1) distributions in a taxation year and elects in prescribed form filed with its return for that year or a preceding year, its pre-104(6) income for ss. 104(6) and (13) shall be computed without regard to (a) all non-CAD-cash s. 107(2.1) distributions to non-residents (including non-Canadian partnerships), or (b) all non-CAD-cash s. 107(2.1) distributions (keeping distribution gains taxed in the trust)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_11, and_assoc]

end rule_ITA_107_2_11

namespace rule_ITA_107_2_12

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_12.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_12 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is a mutual fund trust" = true ∧
    x.premise "Election under s. 107(2.11) was made after December 20, 2000 for a year ending before 2003" = true ∧
    x.premise "Beneficiary proceeds were determined under para. 107(2.1)(e)" = true ∧
    x.candidate "An election under s. 107(2.11) by a mutual fund trust is deemed not made for its 2003 and subsequent taxation years if (a) made after December 20, 2000 for a taxation year ending before 2003 and (b) beneficiary proceeds of disposition were determined under para. 107(2.1)(e)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_12, and_assoc]

end rule_ITA_107_2_12

namespace rule_ITA_107_2_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a pre-2005 beneficiary of a flow-through entity trust" = true ∧
    x.premise "Distribution occurred before 2005 from a para. (h), (i) or (j) s. 39.1(1) flow-through entity trust" = true ∧
    x.premise "Property is not money" = true ∧
    x.premise "Election filed in prescribed form on or before filing-due date for the taxation year" = true ∧
    x.invoked "Where before 2005 a beneficiary of a trust described in para. (h), (i) or (j) of s. 39.1(1) 'flow-through entity' received a distribution of non-money property in satisfaction of a trust interest and timely elects in prescribed form, there shall be added to the beneficiary's cost of that property the least of (a) unused exempt capital gains balance (s. 39.1(1) balance minus s. 39.1 capital gain reductions, twice s. 39.1 taxable capital gain reductions, and prior s. 107(2.2) bumps), (b) excess of property FMV over trust ACB, and (c) the designated amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_2, and_assoc]

end rule_ITA_107_2_2

namespace rule_ITA_107_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Distribution is a SIFT trust wind-up event to which s. 88.1 does not apply" = true ∧
    x.premise "Property is a share and only a single class of shares of a taxable Canadian corporation is distributed" = true ∧
    x.premise "If trust is a SIFT wind-up entity, distribution occurs <= 60 days after the earlier of the two triggering wind-up events" = true ∧
    x.defeats "107(3.1)" = false ∧
    x.candidate "Subsection 107(3.1) applies to a trust's distribution of property to a taxpayer if (a) it is a SIFT trust wind-up event to which s. 88.1 does not apply, (b) the property is a share and all shares distributed on any SIFT trust wind-up event of the trust are of a single class of a taxable Canadian corporation, and (c) where the trust is a SIFT wind-up entity, the distribution occurs <= 60 days after the earlier of the trust's first SIFT wind-up event and the first SIFT wind-up distribution to the trust by another trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3, and_assoc]

end rule_ITA_107_3

namespace rule_ITA_107_3_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Triggered by s. 107(3)" = true ∧
    x.premise "Paragraph (c)(i): at all times at which the trust makes a distribution that is a SIFT trust wind-up event, taxpayer is the only beneficiary under the trust and is a SIFT wind-up entity or taxable Canadian corporation -> trust ACB; (c)(ii): other cases -> interest cost amount" = true ∧
    x.premise "Paragraph (d): 60-month TCP taint if trust interest was TCP" = true ∧
    x.premise "Paragraph (e): liability assumption rollover where maturity amount payable is unchanged" = true ∧
    x.candidate "Where s. 107(3.1) applies to a SIFT trust wind-up distribution: (a) trust disposes of shares at ACB; (b) taxpayer disposes of trust interest at cost amount; (c) taxpayer acquires shares at trust ACB (if taxpayer is sole beneficiary and is a SIFT wind-up entity or taxable Canadian corporation) or at taxpayer's trust-interest cost amount (in any other case); (d) 60-month taxable Canadian property taint if the trust interest was TCP; and (e) qualifying trust liabilities assumed by the corporation with unchanged maturity payout are deemed incurred by the corporation ab initio and never transferred or incurred by the trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_1, and_assoc]

end rule_ITA_107_3_1

namespace rule_ITA_107_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust is described in para. 104(4)(a)" = true ∧
    x.premise "Recipient beneficiary is not the measuring spouse/CLP (spousal trust), settlor (alter ego trust), or settlor/spouse/CLP (joint spousal trust)" = true ∧
    x.premise "Distribution occurs on or before the earlier of reacquisition immediately after the para. 104(4)(a) day and cessation of trust existence" = true ∧
    x.defeats "107(2)" = false ∧
    x.candidate "Subsection 107(2.1) applies (and s. 107(2) does not apply) to property distributed by a para. 104(4)(a) trust (post-1971 spousal/CLP trust, alter ego trust, or joint spousal/CLP trust) where (a) the recipient beneficiary is not the measuring spouse/CLP, settlor taxpayer, or joint pair, and (b) distribution occurs on or before the earlier of reacquisition immediately after the para. 104(4)(a) death day and the trust's cessation of existence." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4, and_assoc]

end rule_ITA_107_4

namespace rule_ITA_107_4_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Distribution of non-excluded property of a personal or prescribed trust in satisfaction of a capital interest" = true ∧
    x.premise "Section 75(2) or s. 94(8.2) attribution rule applied to trust property (or s. 107.4(3) predecessor property) without subsequent FMV disposition" = true ∧
    x.premise "Recipient beneficiary is neither the contributor (other than a predecessor trust) nor an individual in respect of whom s. 73(1) would be applicable on the transfer of capital property from the contributor" = true ∧
    x.premise "Contributor is in existence at the time of distribution" = true ∧
    x.defeats "107(2)" = false ∧
    x.candidate "Subsection 107(2.1) applies (and s. 107(2) does not apply) to a capital-interest distribution of non-excluded property by a personal or prescribed trust where (b) s. 75(2) (ignoring Canadian residence and pre-March 21, 2013 para. 75(3)(c.2)) or s. 94(8.2) (ignoring para. 94(8.1)(a)) applied at a particular time to any property of the trust (or a predecessor trust in a s. 107.4(3) chain) with no intervening FMV disposition, (c) recipient is neither the contributor nor an individual eligible for a s. 73(1) transfer from the contributor, and (d) the contributor is alive/in existence at distribution." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_1, and_assoc]

end rule_ITA_107_4_1

namespace rule_ITA_107_4_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Distribution occurs after December 20, 2002 by a personal trust or prescribed trust" = true ∧
    x.premise "Pre-December 21, 2002 qualifying disposition under s. 107.4(1) by a partnership or corporation" = true ∧
    x.premise "Beneficiary is neither that partnership nor that corporation" = true ∧
    x.defeats "107(2)" = false ∧
    x.candidate "Subsection 107(2.1) applies (and s. 107(2) does not apply) to property distributed after December 20, 2002 by a personal or prescribed trust if (a) before December 21, 2002 there was a s. 107.4(1) qualifying disposition of the property (or predecessor property) by a partnership or corporation to a trust, and (b) the recipient beneficiary is neither that partnership nor that corporation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_2, and_assoc]

end rule_ITA_107_4_2

namespace rule_ITA_107_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Recipient is a non-resident taxpayer (including a non-Canadian partnership)" = true ∧
    x.premise "Distribution is in satisfaction of all or part of a capital interest" = true ∧
    x.premise "Carve-out: NRO shares and subparas. 128.1(4)(b)(i)-(iii) property remain eligible for s. 107(2)" = true ∧
    x.defeats "107(2)" = false ∧
    x.candidate "Subsection 107(2.1) applies (and s. 107(2) does not apply) to a distribution of property — other than shares of an NRO investment corporation or property in subparas. 128.1(4)(b)(i) to (iii) (primarily Canadian real property, Canadian business property, and excluded rights) — by a trust to a non-resident taxpayer (including a partnership other than a Canadian partnership) in satisfaction of all or part of a capital interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5, and_assoc]

end rule_ITA_107_5

namespace rule_ITA_107_5_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paras. 107(2)(a)-(c) do not apply to a distribution of taxable Canadian property solely because of s. 107(5)" = true ∧
    x.premise "Applies for instalment-interest provisions ss. 155, 156, 156.1(1)-(3), 161(2), (4), (4.01)" = true ∧
    x.candidate "Where solely because of s. 107(5) paras. 107(2)(a)-(c) do not apply to a distribution of taxable Canadian property by a trust, for instalment interest provisions (ss. 155, 156, 156.1(1)-(3), 161(2)/(4)/(4.01) and regulations), the trust's Part I tax payable for the year is deemed to be the lesser of (a) its Part I tax payable before specified future tax consequences and (b) what that tax would be if s. 107(5) did not apply to those TCP distributions." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_5_1, and_assoc]

end rule_ITA_107_5_1

namespace rule_ITA_107_6

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_6.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Vendor would otherwise have a loss on disposition of property" = true ∧
    x.premise "Loss accrued while property or substituted property was held by a trust" = true ∧
    x.premise "Either non-resident trust holding non-TCP, OR neither vendor nor any affiliated person held a capital interest in the trust" = true ∧
    x.candidate "Notwithstanding any other provision of the Act, where a vendor (person or partnership) disposes of property at a loss, the loss otherwise determined shall be reduced by the portion reasonably considered to have accrued while (a) the property (or predecessor substituted property) was held by a trust and (b) either (i) the trust was non-resident and the property was not taxable Canadian property of the trust, or (ii) neither the vendor nor any affiliated person (ignoring s. 251.1(3) 'controlled') had a capital interest in the trust. (Encoded as unfloored sub matching the prose 'reduced by'; bounded non-negativity when trust-accrued loss <= vendor loss is proved in PartnershipsTrustsProperties.lean.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_6, and_assoc]

end rule_ITA_107_6

namespace rule_ITA_107_1_DIST

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_DIST.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_DIST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Distribution by ELHT, employee trust, EBP trust, or para. (a.1) s. 108(1) trust in satisfaction of all or part of beneficiary's interest" = true ∧
    x.premise "Paragraph (a): FMV/FMV for ELHT, employee trust, or para. (a.1) trust" = true ∧
    x.premise "Paragraph (b): cost amount for EBP trust; greater(FMV, interest ACB) for beneficiary" = true ∧
    x.premise "Paragraph (c): beneficiary disposes of interest at ACB (no capital gain/loss on interest)" = true ∧
    x.premise "Paragraph (d): depreciable property capital cost and deemed prior CCA carryover" = true ∧
    x.candidate "Where property of an ELHT, employee trust, employee benefit plan trust, or para. (a.1) s. 108(1) employment-benefit trust is distributed to a beneficiary in satisfaction of a trust interest: (a) for ELHT, employee trust, or para. (a.1) trust, trust disposes immediately before at FMV and beneficiary acquires at FMV; (b) for an EBP trust, trust disposes at cost amount and beneficiary acquires at greater of FMV and ACB of the interest; (c) beneficiary disposes of the trust interest at ACB; and (d) depreciable property historical capital cost and deemed prior CCA carry over if trust capital cost > beneficiary deemed cost. (Bilingual note: in subpara. (d)(ii), EN says 'deemed to have been allowed' whereas FR says 'réputé avoir été déductible'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_1_DIST, and_assoc]

end rule_ITA_107_1_DIST

namespace rule_ITA_107_2_RCA

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_RCA.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_RCA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property of a trust governed by a retirement compensation arrangement distributed to a beneficiary in satisfaction of all or part of the beneficiary's interest" = true ∧
    x.premise "Applies for Part I and Part XI.3" = true ∧
    x.candidate "Where property of a trust governed by a retirement compensation arrangement (RCA) is distributed to a beneficiary in satisfaction of a trust interest, for Part I and Part XI.3: (a) trust disposes at FMV; (b) trust deemed to pay a distribution equal to FMV; (c) beneficiary acquires at FMV; (d) beneficiary disposes of trust interest at ACB; and (e) depreciable property historical capital cost and deemed prior CCA carry over if trust capital cost > beneficiary deemed cost." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_2_RCA, and_assoc]

end rule_ITA_107_2_RCA

namespace rule_ITA_107_3_QET_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a beneficiary under a qualifying environmental trust" = true ∧
    x.premise "Taxpayer is a beneficiary under a qualifying environmental trust" = true ∧
    x.premise "Paragraph (b): non-resident beneficiary attribution to a fixed place of business in the site's province" = true ∧
    x.defeats "107.3(1)" = false ∧
    x.performed "Where a taxpayer is a beneficiary under a qualifying environmental trust (QET) in a trust year ending in the taxpayer's year, (a) subject to para. (b), the taxpayer's income, non-capital loss and net capital loss are computed as if the taxpayer's reasonable share of the QET's income or loss from each source were the taxpayer's income or loss from that source, and (b) if the taxpayer is non-resident at any time in the year and such income/loss or a para. 12(1)(z.1)/(z.2) amount would not otherwise be included in taxable income or taxable income earned in Canada, notwithstanding any other provision it is attributed to carrying on business in Canada through a fixed place of business in the province where the QET site is located." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_1, and_assoc]

end rule_ITA_107_3_QET_1

namespace rule_ITA_107_3_QET_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Property of a QET transferred to a beneficiary in satisfaction of all or part of the beneficiary's interest" = true ∧
    x.candidate "Where property of a qualifying environmental trust is transferred to a beneficiary in satisfaction of all or part of the beneficiary's interest, (a) the trust is deemed to dispose of the property at FMV and (b) the beneficiary is deemed to acquire it at FMV." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_2, and_assoc]

end rule_ITA_107_3_QET_2

namespace rule_ITA_107_3_QET_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust ceases to be a qualifying environmental trust" = true ∧
    x.candidate "If a trust ceases to be a qualifying environmental trust, (a) for ss. 111(5.5) and 149(10), the trust is deemed to cease being exempt from Part I tax at that time, (b) each beneficiary immediately before is deemed to receive an amount equal to the beneficiary's reasonable percentage of the FMV of all trust properties immediately after, and (c) each beneficiary is deemed to acquire immediately after an interest in the trust at a cost equal to the para. (b) amount." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_3, and_assoc]

end rule_ITA_107_3_QET_3

namespace rule_ITA_107_3_QET_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Taxation year during which the trust is a qualifying environmental trust" = true ∧
    x.defeats "104(13)" = false ∧
    x.defeats "105(1)" = false ∧
    x.defeats "106(1)" = false ∧
    x.defeats "107(2)" = false ∧
    x.candidate "Subsection 104(13) and sections 105 to 107 do not apply to a trust with respect to a taxation year during which it is a qualifying environmental trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_3_QET_4, and_assoc]

end rule_ITA_107_3_QET_4

namespace rule_ITA_107_4_QD_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Transfer before Dec 21, 2002 by a person/partnership, or after Dec 20, 2002 by an individual" = true ∧
    x.premise "All conditions in paragraphs (a)-(c) and (e)-(j) must be satisfied (para. (d) repealed)" = true ∧
    x.candidate "In s. 107.4, a 'qualifying disposition' of property means a transfer of property to a trust (before Dec 21, 2002 by any person/partnership; after Dec 20, 2002 by an individual) where: (a) no change in beneficial ownership; (b) proceeds would not otherwise be determined under any provision (ignoring ss. 107.4, 69 and 73); (c) transferee trust is resident in Canada; (e) unless contributor is a trust, no other person/partnership has any absolute or contingent beneficiary right (per s. 104(1.1)) immediately after (except co-owners); (f) contributor is not a non-para.-(a)-(e.1)-trust individual if transferee is a para. (a)-(e.1) trust; (g) not part of prohibited post-Dec 17, 1999 / June 5, 2000 acquisition/disposition/funding series; (h) no post-Dec 17, 1999 consideration other than a beneficiary interest or assumed debt secured by the property; (i) s. 73(1) does not and would not apply (ignoring elections and s. 73(1.02)); and (j) listed special trusts (AAT, CCT, ELHT, employee trust, s. 143(1), segregated fund, 149(1)(o.4), EFA, EPSP, RDSP, RESP, SUBP, TFSA) must transfer to the same type of trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_1, and_assoc]

end rule_ITA_107_4_QD_1

namespace rule_ITA_107_4_QD_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): transfer period <= 1 day, no consideration, identical beneficiary value per property/identical-property group (subject to s. 107.4(2.1) fractional-share rule)" = true ∧
    x.premise "Paragraph (b): FHSA, RRSP or RRIF trust-to-trust transfer with the same annuitant or holder" = true ∧
    x.candidate "For para. 107.4(1)(a) (no change in beneficial ownership): (a) except where para. (b) applies, a transferor trust transferring properties within <= 1 day to one or more other trusts for no consideration is deemed not to change beneficial ownership if each beneficiary's beneficial ownership value in each property (or group of identical properties) at the start of the period equals its total value across transferor and transferee trusts at the end of the period; and (b) a transfer between trusts governed by an FHSA, RRSP or RRIF with the same annuitant or holder is deemed not to change beneficial ownership." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2, and_assoc]

end rule_ITA_107_4_QD_2

namespace rule_ITA_107_4_QD_2_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a transferee trust in a para. 107.4(2)(a) trust transfer" = true ∧
    x.premise "Transfer under para. 107.4(2)(a) includes a share and money" = true ∧
    x.premise "Disproportionate money or share interest substitutes for a fractional interest in a share" = true ∧
    x.premise "Value does not exceed lesser($200, FMV of fractional interest)" = true ∧
    x.invoked "For applying para. 107.4(2)(a) to a transfer of property including a share and money, the transferee trust(s) may receive, in lieu of a fractional interest in a share, a disproportionate amount of money or share interest whose value does not exceed the lesser of $200 and the FMV of the fractional interest." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_2_1, and_assoc]

end rule_ITA_107_4_QD_2_1

namespace rule_ITA_107_4_QD_3_A

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_A.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_A x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Qualifying disposition under s. 107.4(1)" = true ∧
    x.premise "Optional written election specifies proceeds >= cost amount and <= FMV; default is cost amount" = true ∧
    x.candidate "On a qualifying disposition to a transferee trust, the transferor's proceeds of disposition of the property are deemed to be (i) where the transferor elects in writing (filed on or before filing-due date or any later time acceptable to the Minister), the specified amount between cost amount immediately before transfer and FMV at transfer, and (ii) in any other case, cost amount to the transferor immediately before transfer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_A, and_assoc]

end rule_ITA_107_4_QD_3_A

namespace rule_ITA_107_4_QD_3_B

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_B.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Qualifying disposition under s. 107.4(1)" = true ∧
    x.premise "Hypothetical stop-loss reduction evaluated at FMV proceeds under s. 100(4), para. 107(1)(c)/(d), or ss. 112(3)-(4.2)" = true ∧
    x.candidate "On a qualifying disposition to a transferee trust, the transferee trust's cost of the property is deemed to be the amount, if any, by which (i) the transferor's proceeds under para. 107.4(3)(a) exceed (ii) the hypothetical stop-loss reduction under s. 100(4), para. 107(1)(c) or (d), or ss. 112(3) to (4.2) had proceeds under para. (a) been equal to FMV at transfer." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_B, and_assoc]

end rule_ITA_107_4_QD_3_B

namespace rule_ITA_107_4_QD_3_ATTR

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_ATTR.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_ATTR x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Qualifying disposition under s. 107.4(1)" = true ∧
    x.premise "Paragraph (d): depreciable property of a prescribed class whose capital cost to transferor exceeds transferee's deemed cost" = true ∧
    x.premise "Paragraph (f): property deemed TCP of transferor under para. 107.4(3)(f) or paras. 44.1(2)(c), 51(1)(f), 85(1)(i), 85.1(1)(a)/(5)/(8)(b), 87(4)/(5), 97(2)(c), or 107(3.1)(d)" = true ∧
    x.premise "Paragraph (g): transferor is a related segregated fund trust (s. 138.1)" = true ∧
    x.premise "Paragraph (h): transferor is a trust to which an individual (other than a trust) transferred property; (h)(i) s. 73(1) applied and reasonable to consider transferred in anticipation of ceasing Canadian residence; (h)(ii) transferred in circumstances where s. 107.4(3) would apply reading s. 107.4(1) without paras. (1)(h) and (i)" = true ∧
    x.premise "Paragraph (i): transferor is a trust other than a personal trust or s. 107(2) prescribed trust" = true ∧
    x.defeats "138.1(1)(i)" = false ∧
    x.candidate "Attribute carryovers on a s. 107.4(3) qualifying disposition: (d) depreciable property historical capital cost and deemed prior CCA carry over when transferor capital cost > transferee deemed cost; (f) 60-month taxable Canadian property taint carries over if transferor held deemed TCP under enumerated rollover rules (note: FR cites alinéa 51(1)d), which is substantively identical to EN para. 51(1)(f) because French folds EN (a)-(b) into the s. 51(1) chapeau); (g) segregated fund trust continuity (disapplying para. 138.1(1)(i) and carrying over s. 138.1(6) acquisition fees); (h) pre-emigration s. 73(1) transfer taint (for para. 104(4)(a.3)) and s. 128.1(10) excluded-right status carry over to transferee trust; and (i) if transferor trust was neither a personal trust nor a s. 107(2) prescribed trust, transferee trust is deemed neither." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_ATTR, and_assoc]

end rule_ITA_107_4_QD_3_ATTR

namespace rule_ITA_107_4_QD_3_INT

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_INT.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_INT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Qualifying disposition under s. 107.4(1)" = true ∧
    x.premise "Paragraph (j): capital interest exchange -> cost-amount proceeds and stop-loss-adjusted cost" = true ∧
    x.premise "Paragraphs (k)-(l): non-disposition beneficial shift -> A × [(B - C)/B] - D added to transferee cost (A = transferor interest cost amount, B = pre-transfer FMV, C = FMV assuming only particular property disposed of, D = lesser(excess(costAmount, FMV), max 107(1)(c)/(d) stop-loss)), A × [(B - C)/B] deducted from transferor cost" = true ∧
    x.premise "Paragraph (m): residual rule -> nil cost if personal trust, else para. (b) cost" = true ∧
    x.premise "Paragraph (n): income interest exchange deemed no disposition for s. 106(2)" = true ∧
    x.candidate "Beneficiary and transferor interest rules on a s. 107.4(3) qualifying disposition: (j) if a beneficiary disposes of a capital interest in a transferor trust and acquires one in the transferee trust, proceeds equal cost amount and new cost equals the amount, if any, by which cost amount exceeds hypothetical para. 107(1)(c)/(d) stop-loss; (k)-(l) if beneficial ownership shifts without disposing of the transferor capital interest, A × [(B - C)/B] - D (floored at zero by ITA s. 257) is added to transferee interest cost and A × [(B - C)/B] is deducted from transferor interest cost — where A is the cost amount of the taxpayer's capital interest in the transferor immediately before transfer, B is its FMV immediately before transfer, C is its FMV at transfer determined as if the only property disposed of were the particular property, and D is lesser(excess(cost amount, FMV), max para. 107(1)(c)/(d) stop-loss) (stays in prose because Expr lacks variable-denominator division /B); (m) if neither (j) nor (k) applies, transferor acquires transferee capital interest at nil (personal trust) or para. (b) cost (other trust); and (n) rollover of an income interest between trusts is deemed not a disposition for s. 106(2)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_3_INT, and_assoc]

end rule_ITA_107_4_QD_3_INT

namespace rule_ITA_107_4_QD_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Capital interest held by a beneficiary and vested indefeasibly" = true ∧
    x.premise "Trust not described in paras. (a)-(e.1) of s. 108(1) 'trust'" = true ∧
    x.premise "Interests not ordinarily disposed of for consideration reflecting net asset FMV" = true ∧
    x.candidate "Where (a) a beneficiary holds a capital interest in a trust, (b) it is vested indefeasibly, (c) the trust is not described in paras. (a)-(e.1) of s. 108(1) 'trust', and (d) interests under the trust are not ordinarily disposed of for consideration reflecting net asset FMV, the FMV of the capital interest is deemed not less than (A - B) × (C/D) (floored at zero by ITA s. 257), where A is total FMV of trust properties, B is total trust debts/obligations, C is unadjusted FMV of the interest, and D is total unadjusted FMV of all beneficiary interests. (Formula stays in prose because Expr lacks variable-denominator division C/D.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_107_4_QD_4, and_assoc]

end rule_ITA_107_4_QD_4

namespace rule_ITA_108_1_ACCINC

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ACCINC.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ACCINC x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Computed without reference to paras. 104(4)(a), (a.1) and ss. 104(5.1), (5.2), (12), 107(4)" = true ∧
    x.premise "Computed as if the maximum allowable s. 104(6) deduction were claimed" = true ∧
    x.premise "Computed without reference to s. 12(10.2) except pre-death payments to a para. 70(6.1)(b) trust" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'accumulating income' of a trust for a taxation year means the amount that would be the trust's income for the year if computed (a) without reference to paras. 104(4)(a) and (a.1) and ss. 104(5.1), (5.2), (12) and 107(4), (b) as if the greatest amount the trust was entitled to claim under s. 104(6) were so claimed, and (c) without reference to s. 12(10.2) except for amounts paid to a para. 70(6.1)(b) trust before the spouse or common-law partner's death." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ACCINC, and_assoc]

end rule_ITA_108_1_ACCINC

namespace rule_ITA_108_1_BEN

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_BEN x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'beneficiary' under a trust includes a person beneficially interested therein." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_BEN, and_assoc]

end rule_ITA_108_1_BEN

namespace rule_ITA_108_1_CI

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CI.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CI x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Post-1999: includes right to enforce payment arising from beneficiary rights (excluding rights acquired before 2000 and disposed of before March 2000)" = true ∧
    x.premise "Excludes an income interest in the trust" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'capital interest' of a taxpayer in a trust means all rights of the taxpayer as a beneficiary under the trust, and after 1999 includes a right (other than a right acquired before 2000 and disposed of before March 2000) to enforce payment of an amount by the trust arising as a consequence of any such right, but does not include an income interest in the trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CI, and_assoc]

end rule_ITA_108_1_CI

namespace rule_ITA_108_1_CA

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CA.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CA x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Applies notwithstanding s. 248(1)" = true ∧
    x.premise "Carve-outs: does not apply for s. 107(3.1), s. 107.4, or a capital interest in a foreign-affiliate trust" = true ∧
    x.premise "Paragraph (a): distribution case = money distributed + cost amounts of other distributed properties" = true ∧
    x.premise "Paragraph (a.1): death coinciding with s. 104(4)/(5) day" = true ∧
    x.premise "Paragraph (b): general case = (A - B) × C/D" = true ∧
    x.defeats "107(3.1)" = false ∧
    x.defeats "107.4(1)" = false ∧
    x.defeats "107.4(3)(j)" = false ∧
    x.defeats "capital interest in a trust that is a foreign affiliate of the taxpayer" = false ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'cost amount' to a taxpayer at any time of a capital interest (or part of it) in a trust means — notwithstanding s. 248(1) and except for s. 107(3.1), s. 107.4, and a foreign-affiliate trust capital interest — (a) on a distribution of money or property in satisfaction of all or part of the interest, money distributed plus trust cost amounts of distributed properties immediately before distribution; (a.1) immediately before death where s. 104(4) or (5) deems a trust disposition at day-end, the para. (b) amount computed as if death ended the preceding day; and (b) in any other case, (A - B) × C/D (floored at zero by ITA s. 257) where A is trust money plus cost amounts of trust properties, B is trust debts/obligations, C is FMV of the capital interest, and D is FMV of all capital interests. (The para. (b) ratio stays in prose because Expr lacks variable-denominator division C/D.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_CA, and_assoc]

end rule_ITA_108_1_CA

namespace rule_ITA_108_1_EO

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EO.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EO x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Portion of debt or obligation assumed by the taxpayer" = true ∧
    x.premise "Reasonably considered applicable to property distributed in satisfaction of the capital interest or part" = true ∧
    x.premise "Distribution is conditional upon the taxpayer's assumption of that portion of the debt or obligation" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'eligible offset' at any time of a taxpayer in respect of all or part of a capital interest in a trust is the portion of any debt or obligation assumed by the taxpayer that can reasonably be considered applicable to property distributed at that time in satisfaction of the interest (or part), if the distribution is conditional upon the assumption by the taxpayer of that portion of the debt or obligation." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EO, and_assoc]

end rule_ITA_108_1_EO

namespace rule_ITA_108_1_ETCG

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ETCG.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ETCG x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): annual gains limit under s. 110.6(1) for the year" = true ∧
    x.premise "Paragraph (b): A - B where A is cumulative gains limit (s. 110.6(1)) at year-end and B is prior-year s. 104(21.2) designations (floored at zero by ITA s. 257)" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'eligible taxable capital gains' of a trust for a taxation year means the lesser of (a) its annual gains limit (s. 110.6(1)) for the year and (b) the amount determined by the formula A - B, where A is its cumulative gains limit (s. 110.6(1)) at year-end and B is the total of all amounts designated under s. 104(21.2) by the trust for preceding taxation years. (By ITA s. 257, A - B is floored at zero when negative.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_ETCG, and_assoc]

end rule_ITA_108_1_ETCG

namespace rule_ITA_108_1_EXCL

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EXCL.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EXCL x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Owned by the trust at the end of 2016 and distributed after the end of 2016" = true ∧
    x.premise "Trust is not an eligible principal-residence trust under subpara. (c.1)(iii.1) of s. 54 in its first post-2016 year" = true ∧
    x.premise "Property would qualify as principal residence ignoring subpara. (c.1)(iii.1) if designated" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'excluded property' of a trust means property owned by the trust at, and distributed by the trust after, the end of 2016 if (a) in its first taxation year beginning after 2016 the trust is not a trust described in subpara. (c.1)(iii.1) of s. 54 'principal residence' and (b) the property would be the trust's principal residence for the distribution year if s. 54 were read without subpara. (c.1)(iii.1) and the trust designated it. (Bilingual note: in para. (b), EN tests the year 'in which the distribution occurs' using hypothetical 'would be / designated', whereas FR says 'au cours de laquelle la disposition est effectuée' using indicative 'était / a désigné'.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EXCL, and_assoc]

end rule_ITA_108_1_EXCL

namespace rule_ITA_108_1_EXEMPT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EXEMPT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'exempt property' of a taxpayer at any time means property any income or gain from the disposition of which by the taxpayer at that time would, because the taxpayer is non-resident or because of a provision contained in a tax treaty, not cause an increase in the taxpayer's tax payable under Part I." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_EXEMPT, and_assoc]

end rule_ITA_108_1_EXEMPT

namespace rule_ITA_108_1_II

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_II.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_II x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Must be a right as a beneficiary under a personal trust" = true ∧
    x.premise "Includes immediate or future, absolute or contingent rights" = true ∧
    x.premise "Post-1999: includes right to enforce payment arising from such right (excluding pre-2000 acquired / pre-March 2000 disposed)" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'income interest' of a taxpayer in a trust means a right (whether immediate or future and whether absolute or contingent) of the taxpayer as a beneficiary under a personal trust to, or to receive, all or any part of the income of the trust and, after 1999, includes a right (other than one acquired before 2000 and disposed of before March 2000) to enforce payment of an amount by the trust arising as a consequence of any such right." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_II, and_assoc]

end rule_ITA_108_1_II

namespace rule_ITA_108_1_IVT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_IVT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'inter vivos trust' means a trust other than a testamentary trust." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_IVT, and_assoc]

end rule_ITA_108_1_IVT

namespace rule_ITA_108_1_PRE72

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PRE72.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PRE72 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Created by will of a taxpayer who died before 1972, OR created before June 18, 1971 inter vivos" = true ∧
    x.premise "Throughout the testing period (creation to earliest of Jan 1, 1993, spouse/CLP death, and particular time), spouse/CLP entitled to all trust income and no other person received or obtained use of income or capital" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'pre-1972 spousal trust' at a particular time means a trust (a) created by the will of a taxpayer who died before 1972 or (b) created before June 18, 1971 during the taxpayer's lifetime, under which throughout the period from creation to the earliest of January 1, 1993, the spouse or common-law partner's death, and the particular time, the spouse/CLP was entitled to receive all trust income arising before death and no other person received or obtained the use of any income or capital before the end of that period." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PRE72, and_assoc]

end rule_ITA_108_1_PRE72

namespace rule_ITA_108_1_PBEN

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PBEN.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PBEN x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Beneficiary under the trust at trust year-end and resident in Canada at that time" = true ∧
    x.premise "Paragraph (a)(i): DTC-eligible under paras. 118.3(1)(a)-(b), OR (a)(ii): attained age 18 before end of beneficiary's year, s. 118(6) dependant due to mental/physical infirmity, with pre-104(14) income <= s. 118(1.1) F" = true ∧
    x.premise "Paragraph (b): settlor, spouse/CLP or former spouse/CLP of settlor, or child/grandchild/great-grandchild of settlor (or spouse/CLP thereof)" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'preferred beneficiary' under a trust for a taxation year means a beneficiary under the trust at year-end who is resident in Canada at that time if (a) the beneficiary is (i) an individual eligible for the disability tax credit under paras. 118.3(1)(a)-(b) for the beneficiary's year, or (ii) an individual aged >= 18 before end of the beneficiary's year, a s. 118(6) dependant dependent due to mental or physical infirmity, with income (ignoring s. 104(14)) <= F in s. 118(1.1); and (b) the beneficiary is the settlor, the settlor's spouse/CLP or former spouse/CLP, or a child, grandchild or great grandchild of the settlor (or spouse/CLP of any such person)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_PBEN, and_assoc]

end rule_ITA_108_1_PBEN

namespace rule_ITA_108_1_SET

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_SET.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_SET x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): deceased individual for a testamentary trust" = true ∧
    x.premise "Paragraph (b)(i): sole creator whose total contributed FMV > all other contributors' FMV" = true ∧
    x.premise "Paragraph (b)(ii): joint spouse/CLP creators whose combined contributed FMV > all other contributors' FMV" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'settlor' means: (a) for a testamentary trust, the deceased individual referred to in the definition 'testamentary trust'; and (b) for an inter vivos trust, (i) if created by the contribution of property by not more than one individual (and FMV of property contributed by that individual at creation or subsequently exceeds FMV contributed by all other persons subsequently, valued at contribution), that individual, or (ii) if created by the joint contribution of property by an individual and spouse/CLP and no other person (and FMV contributed by them exceeds FMV contributed by all other persons subsequently, valued at contribution), that individual and spouse/CLP." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_SET, and_assoc]

end rule_ITA_108_1_SET

namespace rule_ITA_108_1_TT

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TT.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TT x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Arose on and as a consequence of an individual's death (including s. 248(9.1))" = true ∧
    x.premise "Subject to disqualification exclusions (a)-(d) and s. 108(1.1) contribution carve-outs" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'testamentary trust' in a taxation year means a trust arising on and as a consequence of an individual's death (including a s. 248(9.1) trust), excluding: (a) a trust created by a person other than the individual; (b) a post-Nov 12, 1981 trust receiving any non-death contribution before year-end; (c) a pre-Nov 13, 1981 trust receiving a post-June 28, 1982 non-death contribution or whose non-death contributed/substituted property FMV exceeds death-contributed/substituted property FMV; and (d) a trust incurring after Dec 20, 2002 a debt/obligation owed to or guaranteed by a beneficiary or non-arm's-length specified party (subject to exceptions (i)-(iv) for beneficiary distribution rights, rendered services, arm's-length/first-12-month estate payments settled with >= principal FMV property within 12 months or Minister-extended period, and pre-Oct 24, 2012 debts settled within 12 months of TTA 2012 royal assent)." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TT, and_assoc]

end rule_ITA_108_1_TT

namespace rule_ITA_108_1_TRUST

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TRUST.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TRUST x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Exclusions (a)-(e.1) apply across ss. 104(4), (5), (5.2), (12), (13.1), (13.2), (14), (15) and ss. 105-107" = true ∧
    x.premise "Exclusions (f)-(h) (unit trusts, indefeasibly vested trusts with subpara. (i)/(iii)-(vi) carve-backs, and employee ownership trusts) apply to ss. 104(4), (5), (5.2), (12), (14) and (15)" = true ∧
    x.candidate "In Subdivision K (ss. 104 to 108), 'trust' includes an inter vivos trust and a testamentary trust, EXCEPT: (1) in ss. 104(4), (5), (5.2), (12), (13.1), (13.2), (14), (15) and ss. 105 to 107, excludes (a) AAT, ELHT, employee trust, para. 149(1)(o.4) trust, DPSP, EBP, EPSP, FHSA, FRA, PRPP, RDSP, RESP, RPP, RRIF, RRSP, SUBP, and TFSA trusts, (a.1) other employment-benefit trusts (subject to carve-backs), (b) s. 138.1 related segregated fund trusts, (c) s. 143(1) religious congregation trusts, (d) s. 207.5(1) RCA trusts, (e) trusts whose beneficiaries are exclusively para. (a)/(b)/(d) trusts or their beneficiaries, and (e.1) cemetery care and EFA trusts; AND (2) in ss. 104(4), (5), (5.2), (12), (14) and (15), further excludes (f) unit trusts, (g) trusts all interests in which have vested indefeasibly (with 5 carve-backs: spousal/alter-ego/joint-spousal/para. (4)(a.4) trusts, electing trusts, Canadian trusts with >20% non-resident beneficiary FMV, time-limited interests not commensurate with FMV, and post-Dec 17, 1999 liability-financed death-tax-avoidance distributions), and (h) employee ownership trusts." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_TRUST, and_assoc]

end rule_ITA_108_1_TRUST

namespace rule_ITA_108_1_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): qualifying expenditure under s. 118.04, 118.041 or 122.92 of a beneficiary" = true ∧
    x.premise "Paragraph (b): death-year tax payment by another trust to which para. 104(13.4)(b) applies by joint election under subpara. 104(13.4)(b.1)(iii) to the deceased's GRE, not exceeding the incremental federal/provincial tax caused by para. 104(13.4)(b)" = true ∧
    x.candidate "For the s. 108(1) definition 'testamentary trust', a contribution to a trust does not include (a) a beneficiary's qualifying home-accessibility/multigenerational-renovation expenditure under s. 118.04, 118.041 or 122.92, or (b) a payment made to or on behalf of an individual's graduated rate estate by another trust to which para. 104(13.4)(b) applies by joint election under subpara. 104(13.4)(b.1)(iii), on account of the individual's federal or provincial death-year tax, up to the incremental tax attributable to para. 104(13.4)(b). (Bilingual note: FR subpara. (b)(ii) contains a clerical typo citing 'sous-alinéa 104(134)b.1)(iii)' instead of '104(13.4)b.1)(iii)', cured by context.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_1_1, and_assoc]

end rule_ITA_108_1_1

namespace rule_ITA_108_2

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Must be an inter vivos trust with beneficiary interests described by reference to units" = true ∧
    x.premise "Paragraph (a): open-end redeemable units >= 95% of issued unit FMV (ignoring voting rights)" = true ∧
    x.premise "Paragraph (b): closed-end Canadian-resident passive/real-estate trust with >= 80% qualifying property, >= 95% qualifying income, <= 10% single-issuer concentration, and Canadian designated stock exchange listing where required" = true ∧
    x.premise "Paragraph (c): pre-1994 grandfathered real-estate unit trust" = true ∧
    x.candidate "For the purposes of the Act, a trust is a 'unit trust' at any particular time if it is an inter vivos trust whose beneficiaries' interests are described by reference to units AND it meets one of three tests: (a) open-end test — units redeemable on holder demand (or under prescribed redemption conditions) represent >= 95% of total issued unit FMV (ignoring voting rights); (b) closed-end test — resident in Canada throughout the current year, undertaking throughout non-(a) relevant periods limited to passive investing or capital-property real estate/immovables, >= 80% of property in qualifying investments/real property/resource royalties, >= 95% of income (ignoring ss. 39(2), 49(2.1), 104(6)) from such investments (annually or per relevant period), <= 10% of property in any single non-government issuer, and (if relying on Canadian real property) units listed on a Canadian designated stock exchange; or (c) pre-1994 grandfathered real-estate unit trust test." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2, and_assoc]

end rule_ITA_108_2

namespace rule_ITA_108_2_1

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2_1.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Agreement reasonably considered made by the trust to reduce risk from interest rate fluctuations on debt incurred to acquire or refinance subpara. 108(2)(b)(iii) property" = true ∧
    x.candidate "For subpara. 108(2)(b)(iv) (95% qualifying income test for a closed-end unit trust), income derived from or from disposing of an interest-rate hedging agreement made to reduce interest-rate risk on debt incurred to acquire or refinance subpara. 108(2)(b)(iii) property is deemed derived from that property." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_2_1, and_assoc]

end rule_ITA_108_2_1

namespace rule_ITA_108_3

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_3.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_3 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Branch 1 (income interest, s. 54 principal residence, lifetime benefit trust, exempt foreign trust): trust-law income without reference to the Act" = true ∧
    x.premise "Branch 2 (pre-1972 spousal trust, paras. 70(6)(b), 70(6.1)(b), 73(1.01)(c), 104(4)(a)): trust-law income minus s. 83 / s. 131(1) / s. 130(2) dividends" = true ∧
    x.candidate "For s. 108(1) 'income interest', subclause (c.1)(iii.1)(D)(II) of s. 54 'principal residence', s. 60.011(1) 'lifetime benefit trust', and s. 94(1) 'exempt foreign trust', the 'income of a trust' is its trust-law income computed without reference to the Act; and for s. 108(1) 'pre-1972 spousal trust' and paras. 70(6)(b), 70(6.1)(b), 73(1.01)(c) and 104(4)(a), the 'income of a trust' is its trust-law income computed without reference to the Act minus any dividends included therein that are (a) excluded by s. 83 (capital dividends), (b) described in s. 131(1) (capital gains dividends of mutual fund corporations), or (c) governed by s. 131(1) via s. 130(2). (The typed formula models the spousal-trust branch; the first branch is simply trustLawIncome with excludedDividends = 0.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_3, and_assoc]

end rule_ITA_108_3

namespace rule_ITA_108_4

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_4.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_4 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Trust created by a taxpayer by will or otherwise" = true ∧
    x.premise "Safe harbour (a): payment/provision for death duties or trust income/profits taxes" = true ∧
    x.premise "Safe harbour (b): occupation of a s. 54 principal-residence housing unit owned by the trust by the taxpayer, spouse/CLP, former spouse/CLP, or child" = true ∧
    x.candidate "For s. 108(1) 'pre-1972 spousal trust', subparas. 70(6)(b)(ii) and 70(6.1)(b)(ii), and paras. 73(1.01)(c) and 104(4)(a), no person is deemed to have received, obtained, or be entitled to receive/obtain the use of trust income or capital solely because of (a) trust payment/provision for estate, legacy, succession or inheritance duties payable on death of the taxpayer or beneficiary spouse/CLP, or income/profits tax payable by the trust on trust income, or (b) inhabiting of a trust-owned principal residence housing unit by the taxpayer or the taxpayer's spouse/CLP, former spouse/CLP, or child." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_4, and_assoc]

end rule_ITA_108_4

namespace rule_ITA_108_5

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_5.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_5 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): default property-income conduit characterization (yields to specific conduit rules such as ss. 104(19), (21), (22), (27))" = true ∧
    x.premise "Paragraph (b): losses and deductions of a trust do not flow out to beneficiaries" = true ∧
    x.defeats "Part I" = false ∧
    x.candidate "Except as otherwise provided in Part I, (a) an amount included in a beneficiary's income under s. 104(13), s. 104(14) or s. 105 is deemed income from a property that is an interest in the trust and not from any other source, and (b) an amount deductible in computing pre-104(6)/(12) trust income shall not be deducted by a beneficiary in computing the beneficiary's income; for greater certainty, nothing in s. 108(5) affects s. 56(4.1), ss. 74.1-75, s. 120.4, s. 160(1.2), or ITA 1952 s. 74." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_5, and_assoc]

end rule_ITA_108_5

namespace rule_ITA_108_6

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_6.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_6 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Terms of a trust are varied at any time" = true ∧
    x.defeats "108(6)(b)" = false ∧
    x.candidate "Where the terms of a trust are varied, (a) for ss. 104(4), (5) and (5.2) and subject to para. (b), the trust is deemed at and after variation to be the same trust and a continuation of the trust immediately before variation (so variation does not reset the 21-year clock), (b) for greater certainty, para. (a) does not affect para. 104(4)(a.1), and (c) for para. 53(2)(h), s. 107(1), para. (j) of s. 128.1(10) 'excluded right or interest', and s. 248(1) 'personal trust', no pre-variation beneficiary interest is considered consideration for the interest in the varied trust." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_6, and_assoc]

end rule_ITA_108_6

namespace rule_ITA_108_7

abbrev CaseFacts := Findings (ItaPtCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_7.itaPtCond.any (evalItaPtCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_7 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (a): acquisition solely in satisfaction of a right to enforce payment" = true ∧
    x.premise "Paragraph (b): all property-transfer beneficial interests acquired by one person or mutually related persons (with expanded trust-relatedness deemings)" = true ∧
    x.candidate "For para. 53(2)(h), subpara. (c)(i) of s. 94(1) 'exempt amount', s. 107(1), para. (j) of s. 128.1(10) 'excluded right or interest', and para. (b) of s. 248(1) 'personal trust': (a) a trust interest is deemed not acquired for consideration solely because acquired in satisfaction of a beneficiary right to enforce payment; and (b) if all beneficial interests acquired by transferring property to a trust were acquired by one person, or by two or more persons who would be related to each other (treating trusts as related to beneficiaries/related persons and trusts with related beneficiaries as related), every such beneficial interest acquired by such a transfer is deemed acquired for no consideration (preserving personal-trust status). (Bilingual note: EN para. (b) says 'any beneficial interest ... acquired by such a person' whereas FR says 'tout droit de bénéficiaire ... ainsi acquis' — narrower on its face, limiting the deeming to interests acquired by the transfer; shared meaning is the narrower FR reading.)" = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.PartnershipsTrusts.rule_ITA_108_7, and_assoc]

end rule_ITA_108_7

end CaLaw.Semantics.NextOtherPartnershipsTrusts
