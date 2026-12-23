import CaLaw.Rules.CorpBasics
import CaLaw.Semantics.NextOther

namespace CaLaw.Semantics.NextOtherCorpBasics
open CaLaw.Semantics.NextOther CaLaw.Rules
set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

namespace rule_ITA_2_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_2_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The taxable income of a taxpayer for a taxation year is the taxpayer's income for the year plus the additions and minus the deductions permitted by Division C. Every corporation rule in this slice relies on it; the Division B income computation and the Division C deductions beyond this pointer are the ita-income-basics gap, not encoded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_2_2, and_assoc]

end rule_ITA_2_2

namespace rule_ITA_248_CORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_CORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Corporation includes an incorporated company." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_CORP, and_assoc]

end rule_ITA_248_CORP

namespace rule_ITA_248_TAXPAYER

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_TAXPAYER x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Taxpayer includes any person whether or not liable to pay tax." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_TAXPAYER, and_assoc]

end rule_ITA_248_TAXPAYER

namespace rule_ITA_248_BUSINESS

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_BUSINESS x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Business includes a profession, calling, trade, manufacture or undertaking of any kind whatever and, except for the purposes of paragraph 18(2)(c), section 54.2, subsection 95(1) and paragraph 110.6(14)(f), an adventure or concern in the nature of trade, but does not include an office or employment." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_BUSINESS, and_assoc]

end rule_ITA_248_BUSINESS

namespace rule_ITA_248_CCPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_CCPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Canadian-controlled private corporation has the meaning assigned by subsection 125(7), encoded in this slice as ITA-125-7-CCPC; the reference is recorded in the statement, not as an override edge, following the pilot's convention for definitions by cross-reference." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_CCPC, and_assoc]

end rule_ITA_248_CCPC

namespace rule_ITA_248_CANCORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_CANCORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Canadian corporation has the meaning assigned by subsection 89(1). Subsection 89(1) is not encoded in this slice: a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_CANCORP, and_assoc]

end rule_ITA_248_CANCORP

namespace rule_ITA_248_PRIVCORP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_PRIVCORP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Private corporation has the meaning assigned by subsection 89(1), which is not encoded in this slice: a named gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_PRIVCORP, and_assoc]

end rule_ITA_248_PRIVCORP

namespace rule_ITA_248_SCCPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_SCCPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A substantive CCPC is a private corporation (other than a Canadian-controlled private corporation) that is controlled, directly or indirectly in any manner whatever, by one or more individuals resident in Canada, or that would, if each share of the capital stock of a corporation that is owned by a Canadian resident individual were owned by a particular individual, be controlled by the particular individual." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_SCCPC, and_assoc]

end rule_ITA_248_SCCPC

namespace rule_ITA_248_BUSLIMIT

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_248_BUSLIMIT x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Business limit of a corporation for a taxation year means the amount determined under section 125 to be its business limit for the year; the section 125 business limit rules are encoded in this slice." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_248_BUSLIMIT, and_assoc]

end rule_ITA_248_BUSLIMIT

namespace rule_ITA_123_1

abbrev CaseFacts := Findings (CorpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CorpBasics.rule_ITA_123_1.corpCond.any (evalCorpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_1 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.premise "Except where otherwise provided" = true ∧
    x.performed "The tax payable under Part I for a taxation year by a corporation on its taxable income or taxable income earned in Canada, as the case may be (in this section referred to as its amount taxable), is, except where otherwise provided, 38% of its amount taxable for the year. The typed formula carries the 38% rate on the amount taxable input." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_1, and_assoc]

end rule_ITA_123_1

namespace rule_ITA_123_1_SURTAX

abbrev CaseFacts := Findings (CorpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CorpBasics.rule_ITA_123_1_SURTAX.corpCond.any (evalCorpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_1_SURTAX x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.premise "The corporation was not throughout the year an investment corporation or a non-resident-owned investment corporation" = true ∧
    x.premise "Paragraph (b): in the case of a Canadian-controlled private corporation to which subsection 125(1) applies, the amount, if any, by which 15% of the least of the amounts, if any, determined under paragraphs 125(1)(a) to (c) exceeds the amount, if any, determined under paragraph 125.1(1)(b)" = true ∧
    x.premise "Paragraph (c): in the case of a mutual fund corporation, the least of the amounts that would be determined under paragraphs (a) to (c) of the description of A in the definition refundable capital gains tax on hand in subsection 131(6), read without reference to this section" = true ∧
    x.premise "Paragraph (d): in any other case, nil" = true ∧
    x.premise "The proportion counts only the days in the year that are after June 30, 1985 and before 1987" = true ∧
    x.performed "There shall be added to the tax otherwise payable under Part I for each taxation year by a corporation (other than a corporation that was throughout the year an investment corporation or a non-resident-owned investment corporation) an amount equal to that proportion of 5% of the amount, if any, by which the tax payable under Part I for the year, determined without reference to this section, sections 123.2 and 126 (except for the purposes of subsection 125(1) and section 125.1), subsections 127(3) and (5), 127.2(1) and 127.3(1) and paragraph 123(1)(b) and subsection 127(13) of the former Act, and as if subsection 124(1) were read without reference to the words “in a province”, exceeds the branch amount in paragraph (b), (c) or (d), that the number of days in the year after June 30, 1985 and before 1987 is of the number of days in the year. For any taxation year after 1986 the day proportion is nil and so is the surtax. The typed formula takes the branch amount and the day proportion as inputs." = false ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_1_SURTAX, and_assoc]

end rule_ITA_123_1_SURTAX

namespace rule_ITA_123_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation that is a Canadian-controlled private corporation throughout the year, or a substantive CCPC at any time in the year" = true ∧
    x.performed "There shall be added to the tax otherwise payable under Part I for each taxation year by such a corporation an amount equal to 10 2/3% of the lesser of (a) the corporation's aggregate investment income for the year (within the meaning assigned by subsection 129(4), not encoded in this slice: a named gap) and (b) the amount, if any, by which its taxable income for the year exceeds the least of the amounts determined in respect of it for the year under paragraphs 125(1)(a) to (c)." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_3, and_assoc]

end rule_ITA_123_3

namespace rule_ITA_123_4_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_4_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Full rate taxable income, paragraph (a): for a corporation not described in paragraph (b) or (c), the amount by which that portion of its taxable income for the year (or, for greater certainty, if the corporation is non-resident, that portion of its taxable income earned in Canada for the year) that is subject to tax under subsection 123(1) exceeds the total of (i) any amount deducted under subsection 125.1(1) divided by its general rate reduction percentage, (ii) if an amount is deducted under subsection 125.1(2) from the corporation’s tax otherwise payable under this Part for the year, the amount determined in respect of the deduction by the formula in that subsection (A − B), (iii) its income for the year from a personal services business, and (iv) for a credit union throughout the year that deducted an amount under subsection 125(1) because of subsections 137(3) and (4), the product of the amounts determined for B and C in subsection 137(3). The typed formula takes the four amounts as inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_4_1A, and_assoc]

end rule_ITA_123_4_1A

namespace rule_ITA_123_4_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_4_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "Paragraph (b)(iii) does not apply to a corporation that is, throughout the year, a cooperative corporation (within the meaning assigned by subsection 136(2)) or a credit union" = true ∧
    x.candidate "Full rate taxable income, paragraph (b): for a corporation that is a Canadian-controlled private corporation throughout the year or a substantive CCPC at any time in the year, the amount by which that portion of its taxable income for the year that is subject to tax under subsection 123(1) exceeds the total of (i) the amounts that would be determined under subparagraphs (a)(i) to (iv), (ii) the least of the amounts determined under paragraphs 125(1)(a) to (c), and (iii) except for a corporation that is throughout the year a cooperative corporation (subsection 136(2)) or a credit union, its aggregate investment income for the year (subsection 129(4), a named gap). The typed formula takes the component amounts as inputs; for a cooperative corporation or a credit union the aggregate investment income input is nil by the paragraph (b)(iii) exception, which the typed formula cannot branch on and which is recorded here." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_4_1B, and_assoc]

end rule_ITA_123_4_1B

namespace rule_ITA_123_4_1C

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_4_1C x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Full rate taxable income, paragraph (c): if the corporation is throughout the year an investment corporation, a mortgage investment corporation or a mutual fund corporation, it is nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_4_1C, and_assoc]

end rule_ITA_123_4_1C

namespace rule_ITA_123_4_1G

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_4_1G x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The general rate reduction percentage of a corporation for a taxation year is the total of that proportion of 7% that the days in the year before 2008 are of the days in the year, 8.5% for the days in 2008, 9% for 2009, 10% for 2010, 11.5% for 2011 and 13% for the days after 2011; for a taxation year entirely after 2011 the percentage is 13%. Each proportion divides by the number of days in the year, a variable the Expr type cannot divide by, so the computation is carried in prose with the percentages as amounts: a marked gap of the second kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_4_1G, and_assoc]

end rule_ITA_123_4_1G

namespace rule_ITA_123_4_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_4_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.invoked "There may be deducted from a corporation's tax otherwise payable under Part I for a taxation year the product obtained by multiplying the corporation's general rate reduction percentage for the year by the corporation's full rate taxable income for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_4_2, and_assoc]

end rule_ITA_123_4_2

namespace rule_ITA_123_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_123_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.performed "There shall be added to the tax otherwise payable under Part I for each taxation year by a corporation an amount equal to 5% of the corporation's taxable income for the year from a personal services business." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_123_5, and_assoc]

end rule_ITA_123_5

namespace rule_ITA_124_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_124_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.invoked "There may be deducted from the tax otherwise payable by a corporation under Part I for a taxation year an amount equal to 10% of the corporation's taxable income earned in the year in a province." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_124_1, and_assoc]

end rule_ITA_124_1

namespace rule_ITA_124_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_124_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.performed "Notwithstanding subsection 124(1), no deduction may be made under section 124 from the tax otherwise payable under Part I for a taxation year by a corporation in respect of any taxable income of the corporation for the year that is not, because of an Act of Parliament, subject to tax under Part I, or by a prescribed federal Crown corporation that is an agent of Her Majesty." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_124_3, and_assoc]

end rule_ITA_124_3

namespace rule_ITA_124_4_PROV

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_124_4_PROV x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "In section 124, province includes the Newfoundland offshore area and the Nova Scotia offshore area." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_124_4_PROV, and_assoc]

end rule_ITA_124_4_PROV

namespace rule_ITA_124_4_TIEP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_124_4_TIEP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Taxable income earned in the year in a province means the amount determined under rules prescribed for that purpose by regulations made on the recommendation of the Minister of Finance. The prescribed rules (Reg. Part IV) are not encoded in this slice: a named gap; the amount is an input to ITA-124-1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_124_4_TIEP, and_assoc]

end rule_ITA_124_4_TIEP

namespace rule_ITA_125_1A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The paragraph 125(1)(a) amount: the amount, if any, by which the total of (i) the total of all amounts each of which is the amount of income of the corporation for the year from an active business carried on in Canada, other than an amount described in clause (A), (B) or (C) of paragraph (a), (ii) the specified partnership income of the corporation for the year and (ii.1) the specified corporate income of the corporation for the year exceeds the total of (iii) the total of all amounts each of which is a loss of the corporation for the year from an active business carried on in Canada (other than a loss from a business carried on by it as a member of a partnership) and (iv) the specified partnership loss of the corporation for the year. The typed formula carries the total over the encoded definitions." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1A, and_assoc]

end rule_ITA_125_1A

namespace rule_ITA_125_1B

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1B x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The paragraph 125(1)(b) amount: the amount, if any, by which the corporation's taxable income for the year exceeds the total of (i) 100/28 of the total of the amounts that would be deductible under subsection 126(1) from the tax for the year otherwise payable under Part I if those amounts were determined without reference to sections 123.3 and 123.4, (ii) the total of the amounts that would be deductible under subsection 126(2), determined without reference to section 123.4, multiplied by the relevant factor for the year, and (iii) the amount, if any, of the corporation's taxable income for the year that is not, because of an Act of Parliament, subject to tax under Part I. Section 126 and the relevant factor are not encoded in this slice: named gaps, carried as inputs to the typed formula." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1B, and_assoc]

end rule_ITA_125_1B

namespace rule_ITA_125_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation that was, throughout the taxation year, a Canadian-controlled private corporation" = true ∧
    x.invoked "There may be deducted from the tax otherwise payable under Part I for a taxation year by a corporation that was, throughout the taxation year, a Canadian-controlled private corporation, an amount equal to the corporation's small business deduction rate for the taxation year multiplied by the least of (a) the paragraph (1)(a) amount, (b) the paragraph (1)(b) amount and (c) the corporation's business limit for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1, and_assoc]

end rule_ITA_125_1

namespace rule_ITA_125_1_1_RATE

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_1_RATE x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "A corporation's small business deduction rate for a taxation year is the total of that proportion of 17.5% that the days in the year before 2018 are of the days in the year, that proportion of 18% that the days in 2018 are of the days in the year, and that proportion of 19% that the days after 2018 are of the days in the year; for a taxation year entirely after 2018 the rate is 19%. The proportions divide by the number of days in the year, a variable the Expr type cannot divide by, so the computation is carried in prose with the percentages as amounts: a marked gap of the second kind. Paragraphs (d) and (e) are repealed and not encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_1_RATE, and_assoc]

end rule_ITA_125_1_1_RATE

namespace rule_ITA_125_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "125(3)" = false ∧
    x.defeats "125(4)" = false ∧
    x.defeats "125(5)" = false ∧
    x.defeats "125(5.1)" = false ∧
    x.candidate "A corporation's business limit for a taxation year is $500,000 unless the corporation is associated in the taxation year with one or more other Canadian-controlled private corporations, in which case, except as otherwise provided in section 125, its business limit is nil. Whether corporations are associated is determined under section 256, which is not encoded in this slice: a named gap; the association status is an input." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_2, and_assoc]

end rule_ITA_125_2

namespace rule_ITA_125_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "All Canadian-controlled private corporations that are associated with each other in the taxation year file with the Minister in prescribed form an agreement assigning a percentage to one or more of them for the year for section 125" = true ∧
    x.premise "For paragraph 125(3)(a)'s formula ($500,000 * pct): the total of the percentages assigned in the agreement does not exceed 100% (in any other case, paragraph 125(3)(b) makes the business limit nil)" = true ∧
    x.candidate "Notwithstanding subsection (2), if all the Canadian-controlled private corporations that are associated with each other in a taxation year file with the Minister in prescribed form an agreement that assigns for the purpose of section 125 a percentage to one or more of them for the year, the business limit for the year of each of the corporations is (a) if the total of the percentages assigned in the agreement does not exceed 100%, $500,000 multiplied by the percentage assigned to that corporation in the agreement, and (b) in any other case, nil. The typed formula carries paragraph (a); CaLaw.Rules.Expr cannot encode the discontinuous cliff to nil when total assigned percentages exceed 100%, which is carried in conditions as a marked gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_3, and_assoc]

end rule_ITA_125_3

namespace rule_ITA_125_3_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_3_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "The business limit for the year of a corporation under subsection (2), (3) or (4) is reduced by the total of all amounts each of which is the portion, if any, of the business limit that the corporation assigns to another corporation under subsection (3.2)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_3_1, and_assoc]

end rule_ITA_125_3_1

namespace rule_ITA_125_3_2

abbrev CaseFacts := Findings (CorpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CorpBasics.rule_ITA_125_3_2.corpCond.any (evalCorpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_3_2 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a Canadian-controlled private corporation (the first corporation)" = true ∧
    x.premise "The second corporation has an amount of income, for its taxation year, referred to in subparagraph (a)(i) of the definition specified corporate income in subsection (7) from the provision of services or property directly to the first corporation" = true ∧
    x.premise "The first corporation's taxation year ends in the second corporation's taxation year" = true ∧
    x.premise "The amount assigned does not exceed A − B, where A is the amount of income referred to in the first condition and B is the portion of that amount that is deductible by the first corporation in respect of the amount of income referred to in clause (1)(a)(i)(A) or (B) for the year" = true ∧
    x.premise "A prescribed form is filed with the Minister by the first corporation in its return of income for its taxation year and by the second corporation in its return of income for its taxation year" = true ∧
    x.invoked "For the purpose of section 125, a Canadian-controlled private corporation may assign all or any portion of its business limit under subsection (2), (3) or (4) for a taxation year of the first corporation to another Canadian-controlled private corporation for a taxation year of the second corporation, if the conditions in paragraphs (a) to (d) hold; the amount assigned must not exceed the amount determined by the formula A − B in paragraph (c), whose cap the typed formula carries." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_3_2, and_assoc]

end rule_ITA_125_3_2

namespace rule_ITA_125_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Minister" = true ∧
    x.performed "If any of the Canadian-controlled private corporations that are associated with each other in a taxation year has failed to file with the Minister an agreement as contemplated by subsection (3) within 30 days after notice in writing by the Minister has been forwarded to any of them that such an agreement is required for the purpose of any assessment of tax under Part I, the Minister shall, for the purpose of section 125, allocate an amount to one or more of them for the taxation year; the total amount so allocated must equal the least of the amounts that would, if none of the corporations were associated with any other corporation during the year and if the Act were read without reference to subsections (5) and (5.1), be the business limits of the corporations for the year." = false

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_4, and_assoc]

end rule_ITA_125_4

namespace rule_ITA_125_5A

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_5A x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The corporation is a CCPC that has more than one taxation year ending in the same calendar year" = true ∧
    x.premise "The corporation is associated in 2 or more of those taxation years with another CCPC that has a taxation year ending in that calendar year" = true ∧
    x.premise "Applies to each taxation year ending in the calendar year in which it is associated with the other corporation that ends after the first such taxation year ending in that calendar year" = true ∧
    x.premise "Subject to paragraph 125(5)(b)" = true ∧
    x.defeats "125(5)(b)" = false ∧
    x.candidate "Special rules for business limit, paragraph (a): notwithstanding subsections (2), (3) and (4), where a Canadian-controlled private corporation has more than one taxation year ending in the same calendar year and it is associated in two or more of those taxation years with another Canadian-controlled private corporation that has a taxation year ending in that calendar year, the business limit of the first corporation for each taxation year ending in the calendar year in which it is associated with the other corporation that ends after the first such taxation year ending in that calendar year is, subject to paragraph (b), an amount equal to the lesser of (i) its business limit determined under subsection (3) or (4) for the first such taxation year and (ii) its business limit determined under subsection (3) or (4) for the particular taxation year. The typed formula carries the lesser: `blFirst` is the first corporation's business limit determined under subsection (3) or (4) for the first such taxation year, and `blPart` is its business limit determined under subsection (3) or (4) for the particular taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_5A, and_assoc]

end rule_ITA_125_5A

namespace rule_ITA_125_5B

abbrev CaseFacts := Findings (CorpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CorpBasics.rule_ITA_125_5B.corpCond.any (evalCorpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_5B x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The taxation year is less than 51 weeks" = true ∧
    x.candidate "Special rules for business limit, paragraph (b): where a Canadian-controlled private corporation has a taxation year that is less than 51 weeks, its business limit for the year is that proportion of its business limit for the year determined without reference to this paragraph that the number of days in the year is of 365. The typed formula carries the proportion over the constant 365." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_5B, and_assoc]

end rule_ITA_125_5B

namespace rule_ITA_125_5_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_5_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Business limit reduction: notwithstanding subsections (2), (3), (4) and (5), a Canadian-controlled private corporation's business limit for a particular taxation year ending in a calendar year is the amount, if any, by which its business limit otherwise determined for the particular taxation year exceeds the greater of (a) the amount determined by the formula A × B ÷ $90,000, where A is that business limit and B is 0.225% × (C − $10 million), C being the taxable capital employed in Canada (within the meaning assigned by subsection 181.2(1) or 181.3(1) or section 181.4, not encoded in this slice: a named gap) of the corporation or its associated corporations for the years described in subparagraphs (a)(i) to (iii) of the description of C, and (b) the amount determined by the formula D/$500,000 × 5(E − $50,000), where D is the amount determined for A and E is the total of the adjusted aggregate investment income of the corporation and of any corporation with which it is associated, for their taxation years ending in the preceding calendar year. Convention recorded: the two inner differences (C − $10 million) and (E − $50,000) are carried floored at zero, so the reduction cannot increase the limit; an unfloored literal reading of the inner formulas would increase it where both terms are negative, and the strain is recorded here rather than encoded." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_5_1, and_assoc]

end rule_ITA_125_5_1

namespace rule_ITA_125_5_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_5_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of paragraph 125(5.1)(b) (all of (a), (b), and (c) apply cumulatively)" = true ∧
    x.premise "(a) the particular corporation lends or transfers property at any time, either directly or indirectly, by means of a trust or by any other means whatever, to the other corporation" = true ∧
    x.premise "(b) the other corporation is, at the particular time, related to the particular corporation but is not associated with it" = true ∧
    x.premise "(c) it may reasonably be considered that one of the reasons the loan or transfer was made was to reduce the amount determined for E in paragraph 125(5.1)(b) in respect of the particular corporation, or of any corporation with which it is associated, for a taxation year" = true ∧
    x.candidate "Anti-avoidance: a particular corporation and another corporation are deemed to be associated with each other at a particular time for the purposes of paragraph (5.1)(b) if (a) the particular corporation lends or transfers property at any time, directly or indirectly, by means of a trust or by any other means whatever, to the other corporation, (b) the other corporation is, at the particular time, related to the particular corporation but is not associated with it, and (c) it may reasonably be considered that one of the reasons the loan or transfer was made was to reduce the amount determined for E in paragraph (5.1)(b) in respect of the particular corporation, or of any corporation with which it is associated, for a taxation year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_5_2, and_assoc]

end rule_ITA_125_5_2

namespace rule_ITA_125_6

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_6 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "For the purposes of section 125, in respect of those partnerships" = true ∧
    x.premise "In a taxation year, the corporation is a member of a particular partnership" = true ∧
    x.premise "In the year, the corporation or a corporation with which it is associated in the year is a member of one or more other partnerships" = true ∧
    x.premise "It may reasonably be considered that one of the main reasons for the separate existence of the partnerships is to increase the amount of a deduction of any corporation under subsection 125(1)" = true ∧
    x.candidate "Corporate partnerships: where in a taxation year a corporation is a member of a particular partnership and in the year the corporation or a corporation with which it is associated in the year is a member of one or more other partnerships and it may reasonably be considered that one of the main reasons for the separate existence of the partnerships is to increase the amount of a deduction of any corporation under subsection 125(1), the specified partnership income of the corporation for the year shall, for the purposes of section 125, be computed in respect of those partnerships as if all amounts each of which is the income of one of the partnerships for a fiscal period ending in the year from an active business carried on in Canada were nil except for the greatest of those amounts." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_6, and_assoc]

end rule_ITA_125_6

namespace rule_ITA_125_6_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_6_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of section 125, a corporation that is a member, or is deemed by this subsection to be a member, of a partnership that is a member of another partnership shall be deemed to be a member of the other partnership, and the corporation's share of the income of the other partnership for a fiscal period shall be deemed to be equal to the amount of that income to which the corporation was directly or indirectly entitled. The provision deems twice; each deeming carries its own edge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_6_1, and_assoc]

end rule_ITA_125_6_1

namespace rule_ITA_125_6_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_6_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Notwithstanding any other provision of section 125, where a corporation is a member of a partnership that was controlled, directly or indirectly in any manner whatever, by one or more non-resident persons, by one or more public corporations (other than a prescribed venture capital corporation) or by any combination thereof at any time in its fiscal period ending in a taxation year of the corporation, the income of the partnership for that fiscal period from an active business carried on in Canada shall, for the purposes of computing the specified partnership income of a corporation for the year, be deemed to be nil." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_6_2, and_assoc]

end rule_ITA_125_6_2

namespace rule_ITA_125_6_3

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_6_3 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "For the purposes of subsection 125(6.2), a partnership shall be deemed to be controlled by one or more persons at any time if the total of the shares of that person or those persons of the income of the partnership from any source for the fiscal period of the partnership that includes that time exceeds 1/2 of the income of the partnership from that source for that period." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_6_3, and_assoc]

end rule_ITA_125_6_3

namespace rule_ITA_125_7_AA

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_AA x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Active asset, of a particular corporation at any time, means property that is (a) used at that time principally in an active business carried on primarily in Canada by the particular corporation or by a Canadian-controlled private corporation related to it, (b) a share of the capital stock of another corporation connected with the particular corporation (within the meaning assigned by subsection 186(4), a named gap) where the share would be a qualified small business corporation share (subsection 110.6(1), a named gap) on the stated reading substitutions, or (c) an interest of at least 10% by fair market value in a partnership whose property met the stated 50% and all-or-substantially-all fair market value tests over the 24-month period and at that time." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_AA, and_assoc]

end rule_ITA_125_7_AA

namespace rule_ITA_125_7_AB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_AB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Active business carried on by a corporation means any business carried on by the corporation other than a specified investment business or a personal services business, and includes an adventure or concern in the nature of trade." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_AB, and_assoc]

end rule_ITA_125_7_AB

namespace rule_ITA_125_7_AAII

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_AAII x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Adjusted aggregate investment income, of a corporation (other than one deemed not to be a private corporation by subsection 136(1) or 137(7) or section 141.1) for a taxation year, means the amount that would be its aggregate investment income (as defined in subsection 129(4), not encoded in this slice: a named gap) for the year if: (a) paragraph (a) of that definition read as the amount, if any, by which the eligible portion of its taxable capital gains (other than from property that is at disposition an active asset of the corporation) for the year exceeds the eligible portion of its allowable capital losses (other than from such active asset property) for the year; (b) subparagraph (b)(iii) read as a dividend from a corporation connected with it (under subsection 186(4) assuming the corporation is a payer corporation, a named gap); (c) paragraph (a) of the definition of income or loss in subsection 129(4) included income or loss from a specified investment business carried on by it and amounts in respect of a life insurance policy included in computing its income for the year to the extent not otherwise included in aggregate investment income; and (d) no amount were deducted under subsection 91(4) (a named gap) in computing its income for the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_AAII, and_assoc]

end rule_ITA_125_7_AAII

namespace rule_ITA_125_7_CCPC

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_CCPC x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Canadian-controlled private corporation means a private corporation that is a Canadian corporation, other than (a) a corporation controlled, directly or indirectly in any manner whatever, by one or more non-resident persons, by one or more public corporations (other than a prescribed venture capital corporation), by one or more corporations described in paragraph (c), or by any combination of them, (b) a corporation that would, if each share of a corporation owned by a non-resident person, a public corporation (other than a prescribed venture capital corporation) or a corporation described in paragraph (c) were owned by a particular person, be controlled by the particular person, (c) a corporation a class of the shares of the capital stock of which is listed on a designated stock exchange, or (d) in applying subsection (1), paragraphs 87(2)(vv) and (ww) (including, for greater certainty, in applying those paragraphs as provided under paragraph 88(1)(e.2)), the definitions excessive eligible dividend designation, general rate income pool and low rate income pool in subsection 89(1) and subsections 89(4) to (6), (8) to (10) and 249(3.1), a corporation that has made an election under subsection 89(11) and has not revoked it under subsection 89(12)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_CCPC, and_assoc]

end rule_ITA_125_7_CCPC

namespace rule_ITA_125_7_DM

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_DM x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Designated member, of a particular partnership in a taxation year, means a Canadian-controlled private corporation that provides (directly or indirectly, in any manner whatever) services or property to the particular partnership at any time in the corporation's taxation year where, at any time in the year, (a) the corporation is not a member of the particular partnership, and (b) either one of its shareholders holds a direct or indirect interest in the particular partnership, or, if not, the corporation does not deal at arm's length with a person that holds a direct or indirect interest in the particular partnership and it is not the case that all or substantially all of the corporation's income for the year from an active business is from providing services or property to arm's length persons or to arm's length partnerships other than the particular partnership, on the terms paragraph (b) states." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_DM, and_assoc]

end rule_ITA_125_7_DM

namespace rule_ITA_125_7_IAB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_IAB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Income of the corporation for the year from an active business means the total of (a) the corporation's income for the year from an active business carried on by it, including any income for the year pertaining to or incident to that business, other than income for the year from a source in Canada that is a property (within the meaning assigned by subsection 129(4), a named gap), and (b) the amount, if any, included under subsection 12(10.2) in computing the corporation's income for the year. The Division B income computation behind it is the ita-income-basics gap." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_IAB, and_assoc]

end rule_ITA_125_7_IAB

namespace rule_ITA_125_7_PSB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_PSB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Personal services business carried on by a corporation in a taxation year means a business of providing services where (a) an individual who performs services on behalf of the corporation (an incorporated employee), or (b) any person related to the incorporated employee, is a specified shareholder of the corporation and the incorporated employee would reasonably be regarded as an officer or employee of the person or partnership to whom the services were provided but for the existence of the corporation, unless (c) the corporation employs in the business throughout the year more than five full-time employees, or (d) the amount paid or payable to the corporation in the year for the services is received or receivable from a corporation with which it was associated in the year." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_PSB, and_assoc]

end rule_ITA_125_7_PSB

namespace rule_ITA_125_7_SCI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SCI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified corporate income, of a corporation for a taxation year, means the lesser of (a) the lesser of (i) the total of all amounts each of which is income (other than specified farming or fishing income) from an active business of the corporation for the year from the provision of services or property to a private corporation (directly or indirectly, in any manner whatever), where at any time in the year the corporation, one of its shareholders, or a person not dealing at arm's length with either holds a direct or indirect interest in the private corporation and the all-or-substantially-all arm's length condition in clause (B) is not met, and (ii) the total of the portions, if any, of the business limit of a private corporation described in subparagraph (i) that it assigns to the corporation under subsection (3.2), and (b) an amount that the Minister determines to be reasonable in the circumstances. The nested least-of computation is carried in prose in this definition; the amounts it produces are inputs to ITA-125-1A." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SCI, and_assoc]

end rule_ITA_125_7_SCI

namespace rule_ITA_125_7_SFFI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SFFI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified farming or fishing income, of a particular corporation for a taxation year, means income of the particular corporation (other than an amount included in its income under subsection 135(7)) if (a) the income is from the sale of the farming products or fishing catches of the particular corporation's farming or fishing business to another corporation, and (b) the particular corporation deals at arm's length with the other corporation." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SFFI, and_assoc]

end rule_ITA_125_7_SFFI

namespace rule_ITA_125_7_SIB

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SIB x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified investment business, carried on by a corporation in a taxation year, means a business (other than a business carried on by a credit union or a business of leasing property other than real or immovable property) the principal purpose of which is to derive income (including interest, dividends, rents and royalties) from property, but, except where the corporation was a prescribed labour-sponsored venture capital corporation at any time in the year, does not include a business carried on by the corporation in the year where (a) the corporation employs in the business throughout the year more than 5 full-time employees, or (b) an associated corporation provides, in the course of carrying on an active business, managerial, administrative, financial, maintenance or other similar services to the corporation in the year and the corporation could reasonably be expected to require more than 5 full-time employees if those services had not been provided." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SIB, and_assoc]

end rule_ITA_125_7_SIB

namespace rule_ITA_125_7_SPBL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPBL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified partnership business limit, of a person for a taxation year, at any particular time, means the amount determined by the formula (K/L) × M − T, where K is the person's share of the income (determined in accordance with Subdivision J of Division B, the ita-income-basics gap) of partnerships of which the person was a member, for fiscal periods ending in the year, from active businesses carried on in Canada, L is the partnerships' income for those fiscal periods from such businesses, M is the lesser of (a) the subsection 125(2) business limit for a Canadian-controlled private corporation not associated in the taxation year with one or more other Canadian-controlled private corporations and (b) the product (Q/R) × S over the fiscal periods ending in the year (Q the amount in paragraph (a) of the description of M, R 365, S the total days in those fiscal periods), and T is the total of the amounts the person assigns under subsection (8). The formula divides by the variable L, which the Expr type cannot state, so it is carried in prose: a marked gap of the second kind." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPBL, and_assoc]

end rule_ITA_125_7_SPBL

namespace rule_ITA_125_7_SPI

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPI x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified partnership income of a corporation for a taxation year means the amount determined by the formula A + B, where A is the total of all amounts each of which is an amount in respect of a partnership of which the corporation was a member, or a designated member, in the year equal to the least of (a) the amount determined by the formula G − H over the partnership's active business carried on in Canada (G the corporation's shares of partnership income, its income from providing services or property to the partnership, and amounts included under subsections 34.2(2), (3) and (12), a named gap; H the amounts deducted in computing that income), (b) the corporation's specified partnership business limit for the year if it was a member, or the total assigned to it under subsection (8) (nil if none) if it was a designated member, and (c) nil in the stated services-or-property circumstances of subparagraph (c)(ii), and B is the lesser of (a) the total of the amounts determined under subparagraphs 125(1)(a)(iii) and (iv) and (b) the total of the amounts determined by the formula N − O in respect of each such partnership. The nested least-of computation is carried in prose in this definition; the amount it produces is an input to ITA-125-1A." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPI, and_assoc]

end rule_ITA_125_7_SPI

namespace rule_ITA_125_7_SPL

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPL x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Specified partnership loss of a corporation for a taxation year means the total of all amounts each of which is an amount in respect of a partnership of which the corporation was a member in the year determined by the formula A + B, where A is the total of the corporation's shares of the loss (determined in accordance with Subdivision J of Division B, the ita-income-basics gap) of the partnership for a fiscal period ending in the year from an active business carried on in Canada by the corporation as a member of the partnership, and B is the total of the amounts determined by the formula G − H with the amounts determined for G and H in the definition specified partnership income interchanged. The computation is carried in prose in this definition; the amount it produces is an input to ITA-125-1A." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_7_SPL, and_assoc]

end rule_ITA_125_7_SPL

namespace rule_ITA_125_8

abbrev CaseFacts := Findings (CorpCase)

def typedGate (x : CaseFacts) : Bool := CaLaw.Rules.CorpBasics.rule_ITA_125_8.corpCond.any (evalCorpCond x.facts)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_8 x && typedGate x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a person that is a member of a partnership in a taxation year" = true ∧
    x.premise "The person is described in paragraph (b) of the definition designated member in subsection (7) in respect of the designated member in the designated member's taxation year" = true ∧
    x.premise "The specified partnership business limit of the person is in respect of a fiscal period of the partnership that ends in the designated member's taxation year" = true ∧
    x.premise "A prescribed form is filed with the Minister by the designated member in its return of income for its taxation year and by the person in its return of income for its taxation year" = true ∧
    x.invoked "For the purpose of the definition specified partnership income in subsection (7), a person that is a member of a partnership in a taxation year may assign to a designated member of the partnership, for a taxation year of the designated member, all or any portion of the person's specified partnership business limit (determined without reference to this assignment) in respect of the person's taxation year, if the conditions in paragraphs (a) to (c) hold." = true ∧
    typedGate x = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_8, and_assoc]

end rule_ITA_125_8

namespace rule_ITA_125_9

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_9 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.performed "If a corporation provides services or property to a person or partnership that holds a direct or indirect interest in a particular partnership or corporation and one of the reasons for the provision of the services or property to the person or partnership, instead of to the particular partnership or corporation, is to avoid the application of subparagraph (1)(a)(ii) or (ii.1) in respect of the income from the provision of the services or property, no amount in respect of the corporation's income from the provision of the services or property is to be included in the total amount determined under paragraph (1)(a)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_9, and_assoc]

end rule_ITA_125_9

namespace rule_ITA_125_10

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_10 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.premise "The amount is income from an active business of the corporation for the year from the provision of services or property to another corporation with which the corporation is associated" = true ∧
    x.premise "The amount is not deductible by the associated corporation for its taxation year in respect of an amount included in the associated corporation's income that is (i) referred to in any of clauses 125(1)(a)(i)(A) to (C) or (ii) reasonable to consider as attributable to or derived from an amount referred to in clause 125(1)(a)(i)(C)" = true ∧
    x.candidate "Computational rule: for the purpose of determining an amount for a taxation year in respect of a corporation under clause (1)(a)(i)(B) or subparagraph (1)(a)(ii.1), an amount of income is to be excluded if the amount is (a) income from an active business of the corporation for the year from the provision of services or property to another corporation with which the corporation is associated, and (b) not deductible by the associated corporation for its taxation year in respect of an amount included in the income of the associated corporation that is (i) referred to in any of clauses (1)(a)(i)(A) to (C), or (ii) reasonable to consider as being attributable to or derived from an amount referred to in clause (1)(a)(i)(C)." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_10, and_assoc]

end rule_ITA_125_10

namespace rule_ITA_125_1_1

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_1 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation" = true ∧
    x.invoked "There may be deducted from the tax otherwise payable under Part I by a corporation for a taxation year an amount equal to the corporation's general rate reduction percentage for the taxation year (within the meaning assigned by subsection 123.4(1)) multiplied by the lesser of (a) the amount, if any, by which the corporation's Canadian manufacturing and processing profits for the year exceed, where the corporation was a Canadian-controlled private corporation throughout the year, the least of the amounts determined under paragraphs 125(1)(a) to (c) in respect of the corporation for the year, and (b) the amount, if any, by which the corporation's taxable income for the year exceeds the total of (i) where the corporation was a Canadian-controlled private corporation throughout the year, that least amount, (ii) the total of the amounts that would be deductible under subsection 126(2), determined without reference to section 123.4, multiplied by the relevant factor for the year, and (iii) where the corporation was a Canadian-controlled private corporation throughout the year, its aggregate investment income for the year (within the meaning assigned by subsection 129(4), a named gap). The typed formula carries the computation with the least amount, the section 126(2) product and the aggregate investment income as inputs; for a corporation that is not a Canadian-controlled private corporation throughout the year the two CCPC-only subtractions take nil inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_1, and_assoc]

end rule_ITA_125_1_1

namespace rule_ITA_125_1_2

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_2 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "a corporation that generates electrical energy for sale, or produces steam for sale, in a taxation year" = true ∧
    x.invoked "A corporation that generates electrical energy for sale, or produces steam for sale, in a taxation year may deduct from its tax otherwise payable under Part I for the year an amount equal to its general rate reduction percentage for the taxation year (within the meaning assigned by subsection 123.4(1)) multiplied by the amount determined by the formula A − B, where A is the amount, if any, that would, if the definition manufacturing or processing in subsection (3) and in subsection 1104(9) of the Income Tax Regulations were read without reference to paragraph (h) of those definitions (other than for the purpose of applying section 5201 of those Regulations) and if subsection (5) applied for the purpose of subsection (1), be the lesser of (a) the amount determined under paragraph (1)(a) and (b) the amount determined under paragraph (1)(b), and B is that lesser of the amounts determined under paragraphs (1)(a) and (1)(b) computed without the modified reading. The typed formula takes A and B as inputs." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_2, and_assoc]

end rule_ITA_125_1_2

namespace rule_ITA_125_1_3_CMPP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_3_CMPP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Canadian manufacturing and processing profits of a corporation for a taxation year means such portion of the total of all amounts each of which is the income of the corporation for the year from an active business carried on in Canada as is determined under rules prescribed for that purpose by regulation made on the recommendation of the Minister of Finance to be applicable to the manufacturing or processing in Canada of goods for sale or lease. The prescribed rules (Reg. Part LII) are not encoded in this slice: a named gap; the amount is an input to ITA-125.1-1." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_3_CMPP, and_assoc]

end rule_ITA_125_1_3_CMPP

namespace rule_ITA_125_1_3_MP

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_3_MP x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Manufacturing or processing does not include (a) farming or fishing, (b) logging, (c) construction, (d) operating an oil or gas well or extracting petroleum or natural gas from a natural accumulation of petroleum or natural gas, (e) extracting minerals from a mineral resource, (f) processing (i) ore (other than iron ore or tar sands ore) from a mineral resource located in Canada to any stage not beyond the prime metal stage or its equivalent, (ii) iron ore from a mineral resource located in Canada to any stage not beyond the pellet stage or its equivalent, or (iii) tar sands ore from a mineral resource located in Canada to any stage not beyond the crude oil stage or its equivalent, (g) producing industrial minerals, (h) producing or processing electrical energy or steam, for sale, (i) processing natural gas as part of the business of selling or distributing gas in the course of operating a public utility, (j) processing heavy crude oil recovered from a natural reservoir in Canada to a stage not beyond the crude oil stage or its equivalent, (k) Canadian field processing, or (l) any manufacturing or processing of goods for sale or lease if, for any taxation year of a corporation in respect of which the expression is being applied, less than 10% of its gross revenue from all active businesses carried on in Canada was from (i) the selling or leasing of goods manufactured or processed in Canada by it, and (ii) the manufacturing or processing in Canada of goods for sale or lease, other than goods for sale or lease by it." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_3_MP, and_assoc]

end rule_ITA_125_1_3_MP

namespace rule_ITA_125_1_4

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_4 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.candidate "Determination of gross revenue: for the purposes of paragraph (l) of the definition manufacturing or processing in subsection (3), where a corporation was a member of a partnership at any time in a taxation year, (a) there shall be included in the gross revenue of the corporation for the year from all active businesses carried on in Canada that proportion of the gross revenue from each such business carried on in Canada by means of the partnership, for the fiscal period of the partnership coinciding with or ending in that year, that the corporation's share of the income of the partnership from that business for that fiscal period is of the income of the partnership from that business for that fiscal period, and (b) the same proportion of the gross revenue from each activity described in subparagraphs (l)(i) and (ii) engaged in in the course of a business carried on by means of the partnership, for the fiscal period of the partnership coinciding with or ending in that year, shall be included in the corporation's gross revenue from those activities. The proportions divide by partnership income, a variable, and are carried in prose." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_4, and_assoc]

end rule_ITA_125_1_4

namespace rule_ITA_125_1_5

abbrev CaseFacts := Findings (Unit)

def evaluate (x : CaseFacts) : Bool :=
  disposition CaLaw.Rules.CorpBasics.rule_ITA_125_1_5 x

def reference (x : CaseFacts) : Prop :=
  x.actorInScope "the Act" = true ∧
    x.defeats "125.1(3)" = false ∧
    x.candidate "Interpretation: for the purpose of the description of A in subsection (2) and for the purpose of applying the Income Tax Regulations (other than section 5201 of those Regulations) to that subsection other than the description of B, (a) electrical energy and steam are deemed to be goods, and (b) the generation of electrical energy for sale, and the production of steam for sale, are deemed to be, subject to paragraph (l) of the definition manufacturing or processing in subsection (3), manufacturing or processing. The provision deems twice; each deeming carries its own edge." = true

theorem correct (x : CaseFacts) :
    reference x ↔ evaluate x = true := by
  simp [reference, evaluate, disposition, CaLaw.Rules.CorpBasics.rule_ITA_125_1_5, and_assoc]

end rule_ITA_125_1_5

end CaLaw.Semantics.NextOtherCorpBasics
